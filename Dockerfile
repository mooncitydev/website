FROM ghcr.io/getzola/zola:v0.22.1 AS zola

FROM debian:bookworm-slim AS build
COPY --from=zola /bin/zola /usr/local/bin/
WORKDIR /site
COPY . .
RUN zola build

FROM nginx:1.28.3-alpine
COPY --from=build /site/public /usr/share/nginx/html
EXPOSE 80
