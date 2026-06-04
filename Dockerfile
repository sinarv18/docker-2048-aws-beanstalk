# 1. Corrected the base image name and tag
FROM ubuntu:22.04

# 2. Installed unbuffer/zip dependencies (added DEBIAN_FRONTEND to prevent hang ups)
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    nginx \
    curl \
    zip \
    && rm -rf /var/lib/apt/lists/*

# 3. Setting the correct working directory
WORKDIR /var/www/html

# 4. Downloading and extracting the 2048 game
RUN curl -o master.zip -L https://codeload.github.com/gabrielecirulli/2048/zip/master && \
    unzip master.zip && \
    mv 2048-master/* . && \
    rm -rf 2048-master master.zip

EXPOSE 80

# 5. Correct way to pass "daemon off" directly to Nginx without breaking nginx.conf
CMD ["/usr/sbin/nginx", "-g", "daemon off;"]