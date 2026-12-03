#Aldo Tomás Mundo Carrillo
# Imagen base: Node.js 22
FROM node:22-slim
# Carpeta de trabajo dentro del contenedor
WORKDIR /app
# Copia los archivos de dependencias e instala solo las de producción
COPY package*.json ./
RUN npm ci --omit=dev
# Copia el resto del código del proyecto
COPY . .
# Puerto en el que escucha la API dentro del contenedor
ENV PORT=3000
EXPOSE 3000
# Comando para arrancar la API
CMD ["node", "index.js"]
