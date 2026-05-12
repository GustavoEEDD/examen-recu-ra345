# Etapa 1: Compilación (Build)
FROM maven:3.9-eclipse-temurin-23 AS build
WORKDIR /app

# Copiar el archivo pom.xml y descargar dependencias (optimiza la caché de Docker)
COPY pom.xml .

# Copiar el código fuente y compilar el proyecto
COPY src ./src
RUN mvn clean package

# Etapa 2: Ejecución (Runtime)
FROM eclipse-temurin:23-jre AS exec
WORKDIR /app

# Copiar solo el archivo JAR generado desde la etapa anterior
# Ajusta 'target/*.jar' si tu archivo tiene un nombre específico
COPY --from=build /app/target/*.jar app.jar

# Exponer el puerto que usa tu aplicación (ajustar si es distinto)
EXPOSE 8080

# Comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]
