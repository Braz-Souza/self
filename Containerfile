# Stage 1: Build
FROM docker.io/hugomods/hugo:0.123.7 AS builder

WORKDIR /src

COPY . .

RUN hugo --minify

# Stage 2: Serve
FROM docker.io/nginx:alpine

COPY --from=builder /src/public /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80