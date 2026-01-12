FROM php:8.2-apache

RUN a2enmod rewrite \
    && docker-php-ext-enable opcache

COPY index.php config.php /var/www/html/

RUN chown -R www-data:www-data /var/www/html

# Expose port 80
EXPOSE 80