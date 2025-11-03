# Use official Node image
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Copy package files and install
COPY package*.json ./
RUN npm install --production

# Copy source
COPY . .

# Build (if your project has build step; otherwise skip)
# RUN npm run build

# Expose port your backend uses (change if different)
EXPOSE 3000

# Start app (change start script if needed)
CMD ["node", "server.js"]
