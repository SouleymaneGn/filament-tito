# Image PHP avec extensions utiles
FROM php:8.2-fpm

# Installer dépendances système
RUN apt-get update && apt-get install -y \
    git curl libpng-dev libjpeg-dev libfreetype6-dev zip unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd pdo pdo_mysql

# Installer Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Créer le dossier de l'app
WORKDIR /var/www/html

# Copier les fichiers
COPY . .

# Installer dépendances Laravel
RUN composer install --no-dev --optimize-autoloader

# Donner les droits à storage et bootstrap
RUN chmod -R 775 storage bootstrap/cache

# Exposer le port Render
EXPOSE 10000

# Commande de démarrage
CMD php artisan serve --host 0.0.0.0 --port 10000
