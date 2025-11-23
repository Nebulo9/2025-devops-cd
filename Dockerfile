FROM eclipse-temurin:21-jdk-alpine AS builder

WORKDIR /tmp

COPY . .

RUN ./mvnw clean package -DskipTests

FROM eclipse-temurin:21-jre-alpine AS runner
WORKDIR /app
COPY --from=builder /tmp/target/*.jar ./app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]