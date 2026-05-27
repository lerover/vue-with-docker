FROM node:26-alpine3.22

COPY package.*.json /app/

WORKDIR /app

RUN npm install 

COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]