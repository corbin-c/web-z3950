FROM node:lts-slim

RUN apt-get update && apt-get install -y yaz && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

EXPOSE 5000

CMD ["node", "main.js"]
