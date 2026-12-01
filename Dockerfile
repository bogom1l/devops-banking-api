# ==================================
# STAGE 1: BUILD
# ==================================

FROM maven:3.9.9-eclipse-temurin-21 AS builder

WORKDIR /app

# Copy Maven configuration first
COPY pom.xml .

# Download dependencies
RUN mvn -B dependency:go-offline

# Copy application source code
COPY src ./src

# Build executable JAR
RUN mvn -B package -DskipTests


# ==================================
# STAGE 2: PRODUCTION RUNTIME
# ==================================

FROM eclipse-temurin:21-jre

WORKDIR /app

# Copy only the compiled JAR from builder stage
COPY --from=builder /app/target/banking-api-1.0.0.jar app.jar

# Application port
EXPOSE 8080

# Start application
ENTRYPOINT ["java", "-jar", "app.jar"]

