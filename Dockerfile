FROM node:22-bookworm
WORKDIR /app
COPY fischerchess.zip .
RUN unzip -q fischerchess.zip
WORKDIR /app/fc
RUN npm install --omit=dev
ENV NODE_ENV=production PORT=3000
EXPOSE 3000
CMD ["npm","start"]
