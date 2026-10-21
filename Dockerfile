FROM node:26.12.1-slim@sha256:1653c74b30c27b26f68c2d21279be12139d2ba723e3a682c425ec4bfb6070422

ENV NODE_ENV=production

# Install app dependencies from the lockfile.
WORKDIR /usr/src/app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund && npm cache clean --force

# Bundle app source.
COPY . .

USER node
EXPOSE 8080
CMD ["node", "app.mjs"]
