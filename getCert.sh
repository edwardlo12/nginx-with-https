echo $1
docker run -it --rm --name certbot \
    -v "/etc/letsencrypt:/etc/letsencrypt" \
    -v "/var/lib/letsencrypt:/var/lib/letsencrypt" \
    -p 8080:80 \
    certbot/certbot certonly --standalone --preferred-challenges http -d $1