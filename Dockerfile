# All the commands written in all-caps are part of the Dockerfile language

# Install Node JS
FROM node:13-alpine

# Normally it's better to set environment variables in Docker Compose file,
# as we can change the values of these variables later without being forced
# to rebuild the image completely.
ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PWD=password

# RUN command allows us to execute any Linux command.
# This directory will be creasted inside the container, and not on the host.
RUN mkdir -p /home/app

# Copy current host folder files to /home/app inside the container environment
COPY ./app /home/app

# set default dir so that next commands executes in /home/app dir
WORKDIR /home/app

# will execute npm install in /home/app because of WORKDIR
RUN npm install

# CMD executes entry point Linux command. In this case, it would be 'node server.js'.
# no need for /home/app/server.js because of WORKDIR
CMD ["node", "server.js"]
