# Página web (HTML/CSS/JS servidos con nginx)
FROM nginx:1.28-alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY frontend/ /usr/share/nginx/html/

# sesion.js busca la API en http://localhost:8000. SOLO en la copia que va dentro de la
# imagen se cambia por /api; tu archivo original no se toca y en local sigue igual.
RUN sed -i "s#http://localhost:8000#/api#" /usr/share/nginx/html/sesion.js \
 && grep -q "const API_URL = '/api'" /usr/share/nginx/html/sesion.js

EXPOSE 80
