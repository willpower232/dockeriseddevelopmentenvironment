FROM php:8.6-fpm

LABEL com.centurylinklabs.watchtower.enable="false"

COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie

# I don't know if this actually does anything
RUN ln -sf /usr/share/zoneinfo/Europe/London /etc/localtime

# dependencies
RUN apt update && apt install -y git zip unzip curl mariadb-client sqlite3 zlib1g-dev libpng-dev libzip-dev libicu-dev libtidy-dev libmagickwand-dev libonig-dev

# extensions I seem to need all the time:
# binary calculation functions and precision handling
# image exif functions
# image manipulation functions
# internationalization and locale awareness functions
# mysqli integration
# execution caching (opcache now always available so don't ask for it again)
# pdo + mysql integration
# Tidy HTML clean and repair integration
# ZIP integration

RUN docker-php-ext-install -j $(nproc) bcmath exif gd intl mbstring mysqli pdo_mysql tidy zip

RUN pie install --auto-install-build-tools phpredis/phpredis

# todo fix pie install imagick/imagick

# composer ftw
RUN curl -Ss https://getcomposer.org/installer | php && \
    mv composer.phar /usr/local/bin/composer

# install any composer dependencies at the end

# install node if you want to add node-based binaries
#RUN apt update \
#	&& apt install -y gnupg \
#	&& curl -sL https://deb.nodesource.com/setup_10.x | bash - \
#	&& apt install -y nodejs npm \
#	&& apt purge -y --auto-remove gnupg

# for example, chrome-pdf
#RUN apt install -y gconf-service \
#	libasound2 \
#	libatk1.0-0 \
#	libatk-bridge2.0-0 \
#	libc6 \
#	libcairo2 \
#	libcups2 \
#	libdbus-1-3 \
#	libexpat1 \
#	libfontconfig1 \
#	libgcc1 \
#	libgconf-2-4 \
#	libgdk-pixbuf2.0-0 \
#	libglib2.0-0 \
#	libgtk-3-0 \
#	libnspr4 \
#	libpango-1.0-0 \
#	libpangocairo-1.0-0 \
#	libstdc++6 \
#	libx11-6 \
#	libx11-xcb1 \
#	libxcb1 \
#	libxcomposite1 \
#	libxcursor1 \
#	libxdamage1 \
#	libxext6 \
#	libxfixes3 \
#	libxi6 \
#	libxrandr2 \
#	libxrender1 \
#	libxss1 \
#	libxtst6 \
#	ca-certificates \
#	fonts-liberation \
#	libappindicator1 \
#	libnss3 \
#	lsb-release \
#	xdg-utils \
#	wget \
#	&& npm install -g --unsafe-perm chrome-pdf

# how to get wkhtmltopdf
#ADD https://github.com/wkhtmltopdf/wkhtmltopdf/releases/download/0.12.5/wkhtmltox_0.12.5-1.stretch_amd64.deb /tmp/
#RUN apt update \
#        && apt -y install libxrender1 fontconfig xfonts-base xfonts-75dpi libfreetype6 libjpeg62-turbo libpng16-16 libx11-6 libxcb1 libxext6 \
#        && dpkg -i /tmp/wkhtmltox_0.12.5-1.stretch_amd64.deb \
#        && rm /tmp/*.deb

# powershell support
#ADD https://github.com/PowerShell/PowerShell/releases/download/v6.1.2/powershell_6.1.2-1.debian.9_amd64.deb /tmp/
#ADD http://security.debian.org/debian-security/pool/updates/main/o/openssl/libssl1.0.0_1.0.1t-1+deb8u10_amd64.deb /tmp/
#RUN apt update \
#        && apt -y install liblttng-ust0 \
#        && dpkg -i /tmp/libssl1.0.0_1.0.1t-1+deb8u10_amd64.deb \
#        && dpkg -i /tmp/powershell_6.1.2-1.debian.9_amd64.deb \
#        && rm /tmp/*.deb

# does not support 8.6 yet
# RUN pie install xdebug/xdebug

# run things as your main user for ease
RUN mkdir /home/wp && useradd wp --shell /bin/bash && chown -R wp:wp /home/wp
USER wp
RUN mkdir -p /home/wp/.composer/cache/{files,repo}
WORKDIR /home/wp

RUN composer config --global --no-plugins allow-plugins.ergebnis/composer-normalize true \
    && composer global require ergebnis/composer-normalize
