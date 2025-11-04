# Use an official base image (example: Node.js)
FROM node:18

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the application code
COPY . .

# Expose the port your app runs on (example: 3000)
EXPOSE 3000

# Start the application
CMD ["npm", "start"]