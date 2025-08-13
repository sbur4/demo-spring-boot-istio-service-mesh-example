FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

COPY build/libs/demo-spring-boot-istio-service-mesh-example-1.0-SNAPSHOT.jar app.jar

LABEL istio.inject="true"

ENTRYPOINT ["java", "-jar", "app.jar"]