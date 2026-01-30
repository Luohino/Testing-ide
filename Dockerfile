# Use a stable Node.js version
FROM node:20-bullseye

# Install build dependencies for Electron and native modules
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    libx11-dev \
    libxkbfile-dev \
    libsecret-1-dev \
    libkrb5-dev \
    && rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies (ignoring scripts first to avoid build failures before full copy)
RUN npm install --ignore-scripts

# Copy the rest of the source code
COPY . .

# Run the build/rebuild
RUN npm run build || echo "Build failed, but continuing for debugging"

# Command to start the app (will need X11 forwarding to see GUI)
CMD [ "npm", "run", "start" ]
