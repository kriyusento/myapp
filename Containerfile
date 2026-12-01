
FROM python:3.12-slim

WORKDIR /app

# Update daftar paket dan instal pembaruan keamanan
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

# Install dependency Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Salin aplikasi
COPY app.py .

# Buat user non-root
RUN useradd -u 1001 -m appuser

USER 1001

EXPOSE 8080

CMD ["gunicorn", "-b", "0.0.0.0:8080", "app:app"]
