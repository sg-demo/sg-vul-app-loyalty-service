# syntax=docker/dockerfile:1
# Service: loyalty-service
# Owner: team-growth
ARG BUILD_DATE
FROM openjdk:17.0.2-jdk
LABEL org.opencontainers.image.title="loyalty-service-dev"
ENV JAVA_TOOL_OPTIONS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"
ENV SPRING_PROFILES_ACTIVE=local
WORKDIR /workspace
COPY . /workspace
RUN mkdir -p /workspace/.m2
EXPOSE 8080 5005
CMD ["sh","-c","./mvnw spring-boot:run"]
