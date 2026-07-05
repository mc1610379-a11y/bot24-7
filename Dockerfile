FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy bot files
COPY bot.js .
COPY advanced-bot.js .

# Create logs directory
RUN mkdir -p logs

# Health check
HEALTHCHECK --interval=60s --timeout=10s --start-period=10s --retries=3 \
  CMD node -e "require('fs').existsSync('logs/bot-monitor.log') ? process.exit(0) : process.exit(1)"

# Run the advanced bot by default
CMD ["node", "advanced-bot.js"]
