FROM node:20-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install -g pnpm

RUN pnpm install

# Copy project files
COPY . .

# Build the application
RUN pnpm run build

# Expose port
EXPOSE 3000



# Start the application
CMD ["pnpm", "start"] 
