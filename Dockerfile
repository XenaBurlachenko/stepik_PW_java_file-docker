FROM maven:3.8-openjdk-11-slim

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN apt-get update && apt-get install -y \
    libnss3 libnspr4 libatk-bridge2.0-0 libatk1.0-0 \
    libdrm2 libxkbcommon0 libxcomposite1 libxdamage1 \
    libxrandr2 libgbm1 \
    && mvn dependency:go-offline \
    && mvn exec:java -e -Dexec.mainClass=com.microsoft.playwright.CLI -Dexec.args="install" \
    && rm -rf /var/lib/apt/lists/*

CMD ["mvn", "test"]