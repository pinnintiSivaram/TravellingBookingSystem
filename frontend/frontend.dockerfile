# Stage 1: Build
FROM node:20-alpine AS build

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the project
COPY . .

# Ensure env variable is set (default to backend in docker network)
ARG REACT_APP_BASE_URL=http://backend:5000
ENV REACT_APP_BASE_URL=$REACT_APP_BASE_URL

# Build React app
RUN npm run build

# Stage 2: Serve with Nginx
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
