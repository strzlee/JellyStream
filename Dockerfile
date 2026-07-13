FROM python:3.11-slim

WORKDIR /app

# Abhängigkeiten installieren
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Python-Dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Projekt-Dateien kopieren
COPY api/ /app/api/
COPY sites/ /app/sites/

WORKDIR /app/api

# API-Port exponieren
EXPOSE 3000

# Health-Check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:3000/health || exit 1

# API starten
CMD ["python", "main.py"]
