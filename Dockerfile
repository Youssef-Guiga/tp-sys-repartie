FROM maven:3.9-eclipse-temurin-17

WORKDIR /app

# Cache dependencies first
COPY pom.xml .
RUN mvn dependency:go-offline -q

# Copy source
COPY src ./src

# Build (generates proto stubs + compiles)
RUN mvn clean install -q

EXPOSE 9090

CMD ["java", "-jar", "target/alternated-mutex-server.jar"]
