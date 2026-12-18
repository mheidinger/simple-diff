FROM node:26.15.1-alpine AS builder

COPY . .
RUN npm install
RUN npm run build

FROM nginx:1.31-alpine

COPY nginx.config /etc/nginx/conf.d/default.conf
COPY --from=builder build /usr/share/nginx/html