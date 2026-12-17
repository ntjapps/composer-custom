# Base pinned by digest (multi-arch index): `docker buildx imagetools inspect composer:latest`, copy the top-level "Digest:".
# Dependabot (docker, target dev) opens a PR when the digest moves. PECL extensions and the Laravel installer are version-pinned.
FROM composer:latest@sha256:513292111b748cce9a7a781a50a2a8d8cdffbb7d846d8c9434fa6ef43068e818

# Install Postgres Database Extension and PECL Redis extension
RUN apk --no-cache update && apk --no-cache upgrade && \
    apk --no-cache add pcre-dev zlib-dev libmemcached-dev ${PHPIZE_DEPS} && \
    pecl install redis-6.3.0 memcached-3.4.0 && \
    docker-php-ext-enable redis memcached && \
    apk --no-cache add postgresql-dev && \
    docker-php-ext-install pdo_pgsql && \
    apk del pcre-dev ${PHPIZE_DEPS} && \
    composer global require laravel/installer:5.33.0

# Check composer version as a test
RUN composer --version
