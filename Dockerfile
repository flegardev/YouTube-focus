FROM node:24-bookworm-slim AS build
WORKDIR /extension
COPY extension/package.json extension/package-lock.json ./
RUN npm ci
COPY extension/ .
RUN npm run check && npm run lint && npm test && npm run package

FROM scratch AS artifact
COPY --from=build /extension/dist/*.zip /
