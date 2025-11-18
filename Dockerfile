FROM php:7.4-apache

# Install dependencies
RUN apt-get update && apt-get install -y \
    unzip curl libpng-dev libjpeg-dev libpq-dev mariadb-client libicu-dev \
    && docker-php-ext-install intl mysqli gd opcache

# Copy Moodle
COPY moodle /var/www/html

# Set permissions
RUN chown -R www-data:www-data /var/www/html
RUN a2enmod rewrite

# Expose port
EXPOSE 80
