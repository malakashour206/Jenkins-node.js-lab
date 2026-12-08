
# Stage 1: Dependencies
FROM node:22 AS dependencies

WORKDIR /app

# Create package.json and install Express
RUN npm init -y && npm install express


# Stage 2: Production
FROM node:22-alpine AS production

WORKDIR /app

# Copy installed dependencies from Stage 1
COPY --from=dependencies /app/node_modules ./node_modules

# Copy application code
COPY app.js .

EXPOSE 8000

CMD ["node", "app.js"]
