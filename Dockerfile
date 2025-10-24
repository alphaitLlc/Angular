# syntax=docker/dockerfile:1

# Étape 1 : Utiliser l'image Node.js officielle légère
FROM node:lts-alpine

# Étape 2 : Installer Angular CLI globalement
RUN npm install -g @angular/cli

# Étape 3 : Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Étape 4 : Copier les fichiers package.json et package-lock.json
COPY package*.json ./

# Étape 5 : Installer les dépendances du projet
RUN npm install

# Étape 6 : Copier le reste du projet Angular
COPY . .

# Étape 7 : Exposer le port Angular (4200 par défaut)
EXPOSE 4200

# Étape 8 : Lancer le serveur Angular accessible depuis l'extérieur du conteneur
CMD ["ng", "serve", "--host", "0.0.0.0"]
