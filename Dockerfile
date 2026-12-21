
# Imagen base de Nginx ligera
FROM nginx:alpine

# Copiar los archivos de la aplicación al servidor web
COPY src/ /usr/share/nginx/html/

# Exponer el puerto HTTP
EXPOSE 80
