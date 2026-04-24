FROM deathwalker66/alpine

LABEL Maintainer="CatDEV <dev.catnet@gmail.com>"

### COPY
COPY ./PRC/profile /etc/profile
COPY SCP /SCP

### ENV
ENV PHP_MEMORY_LIMIT=256M \
    PHP_MAX_EXECUTION_TIME=300

### [ RUN ]
### [!]: Replace \ + && with ;\
RUN set -eux ;\
### Install Packages
    apk --no-cache add \
### PHP 8.x
### Core Packages
    php \
### Core Extensions
    php-session \
    php-mbstring ;\
### php-cli
    mkdir /APP ;\
### Set Script Dir
    chmod +x /SCP/* ;\
### Clean [!]
    /SCP/clean.sh

### [ EXPOSE ]
EXPOSE 22 8000

### [ ENTRYPOINT ]
ENTRYPOINT ["/usr/bin/dumb-init", "--"]

### [ CMD ]
CMD ["/SCP/entrypoint.sh"]
