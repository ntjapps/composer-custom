# Base pinned by digest (multi-arch index): `docker buildx imagetools inspect composer:latest`, copy the top-level "Digest:".
# Dependabot (docker, target dev) opens a PR when the digest moves. PECL extensions and the Laravel installer are version-pinned.
FROM composer:latest@sha256:e9b7acaf51666397cca0df2e570b7e1bf01a3bb8154737244025b6e215baaa0e

# Install Postgres Database Extension and PECL Redis extension
RUN apk --no-cache update && apk --no-cache upgrade && \
    apk --no-cache add pcre-dev zlib-dev libmemcached-dev ${PHPIZE_DEPS} && \
    pecl install redis-6.4.0 memcached-3.4.0 && \
    docker-php-ext-enable redis memcached && \
    apk --no-cache add postgresql-dev && \
    docker-php-ext-install pdo_pgsql && \
    apk del pcre-dev ${PHPIZE_DEPS} && \
    composer global require laravel/installer:5.33.0

# Check composer version as a test
RUN composer --version
