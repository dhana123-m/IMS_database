FROM mysql:8.0

ENV MYSQL_ROOT_PASSWORD=Admin123
ENV MYSQL_DATABASE=Ims_db

# Install Node.js (for fake web server)
RUN apt-get update && apt-get install -y nodejs npm

# Create simple HTTP server
RUN echo "const http = require('http'); \
http.createServer((req,res)=>{res.end('MySQL Running');}).listen(10000,'0.0.0.0');" > server.js

EXPOSE 3306
EXPOSE 10000

CMD ["sh", "-c", "mysqld & node server.js"]
