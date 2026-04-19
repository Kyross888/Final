FROM php:8.2-apache

# Enable Apache modules required for PWA
RUN a2enmod rewrite headers

# Install PHP extensions
RUN docker-php-ext-install pdo pdo_mysql

# Set default page to login.html
RUN echo "DirectoryIndex login.html index.html index.php" >> /etc/apache2/apache2.conf

# Copy all project files
COPY . /var/www/html/

# Copy Apache config
COPY apache.conf /etc/apache2/sites-enabled/000-default.conf

# Set permissions
RUN chown -R www-data:www-data /var/www/html \
    && find /var/www/html -type f -exec chmod 644 {} \; \
    && find /var/www/html -type d -exec chmod 755 {} \;

# Make start script executable
RUN chmod +x /var/www/html/start.sh

EXPOSE 8080

CMD ["/var/www/html/start.sh"]
