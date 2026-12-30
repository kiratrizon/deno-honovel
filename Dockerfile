# specific version of deno to make vite working
FROM denoland/deno:2.7.11

WORKDIR /app

COPY . .

RUN deno install --entrypoint vendor/honovel/framework/src/hono/run-server.ts

# add env variables for deno
ENV APP_ENV=production
ENV APP_DEBUG=false
ENV APP_HOST=0.0.0.0
ENV APP_PORT=8081

# make .env file available
CMD ["sh", "-c", "ln -sf /etc/secrets/.env /app/.env && exec deno run -A --env-file=/app/.env vendor/honovel/framework/src/hono/run-server.ts"]
