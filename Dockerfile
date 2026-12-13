
# Imagem base do servidor Nginx
FROM nginx:alpine

# Remove a página padrão
RUN rm -rf /usr/share/nginx/html/*

# Copia todos os arquivos e pastas do GitHub
COPY . /usr/share/nginx/html/

# Porta utilizada pelo servidor
EXPOSE 80

# Inicia o Nginx
CMD ["nginx", "-g", "daemon off;"]
