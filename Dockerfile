# syntax=docker/dockerfile:1
# Service: loyalty-service
# Owner: team-growth
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:17.0.10-al2023
WORKDIR /opt/app
COPY --from=build /src/target/loyalty-service.jar /opt/app/loyalty-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/loyalty-service.jar"]
