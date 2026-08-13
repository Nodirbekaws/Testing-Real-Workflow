# Multi-stage Dockerfile for Node.js acquisitions application

# Base image with Node.js
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy source code
COPY . .

# Create non-root user for security

EXPOSE 3000


CMD ["npm", "start"]
