FROM node:24-alpine

ENV MONGO_URI=mongodb://admin:password@0.0.0.0:27017/user-account?authSource=admin \
    MONGO_USERNAME=admin \
    MONGO_PASSWORD=password 

RUN mkdir -p /home/app

COPY . ./home/app

WORKDIR /home/app

RUN npm install --production

CMD [ "npm", "run", "start" ]