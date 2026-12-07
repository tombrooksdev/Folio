# Pinned by digest so the base image can't change under us. Dependabot proposes updates.
FROM node:25-alpine@sha256:bdf2cca6fe3dabd014ea60163eca3f0f7015fbd5c7ee1b0e9ccb4ced6eb02ef4
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY CHANGELOG.md ./
COPY src ./src
COPY public ./public
COPY scripts ./scripts
ENV NODE_ENV=production FOLIO_DB=/data/folio.db FOLIO_UPLOAD_DIR=/data/uploads PORT=3000
VOLUME /data
EXPOSE 3000
USER node
CMD ["node", "src/server.js"]
