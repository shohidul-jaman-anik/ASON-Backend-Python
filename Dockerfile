FROM python:3.11-bullseye

WORKDIR /app

# Install Xvfb and necessary dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libnss3 \
    libatk-bridge2.0-0 \
    libdrm2 \
    libgbm1 \
    libasound2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxcursor1 \
    libxdamage1 \
    libxrandr2 \
    libx11-xcb1 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    fonts-liberation \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

# Install Playwright and Chromium
RUN pip install --no-cache-dir playwright
RUN playwright install --with-deps chromium

# Copy requirements and install Python packages
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Set environment variables
ENV DISPLAY=:99 

# Expose port
EXPOSE 5000

# Start Xvfb and run the application
CMD Xvfb :99 -screen 0 1920x1080x24 & hypercorn appws:app --bind 0.0.0.0:5000