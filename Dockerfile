# Etapa 1: instala solo las dependencias de producción
FROM node:24-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# Etapa 2: imagen final, con las dependencias ya instaladas y el código
FROM node:24-alpine
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=8080
COPY --from=deps /app/node_modules ./node_modules
COPY package.json ./
COPY src ./src
RUN mkdir -p logs uploads && chown node:node logs uploads
USER node
EXPOSE 8080
CMD ["npm", "start"]
