FROM python:3.15-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml README.md requirements.txt requirements.lock rackpulse_console.py ./
COPY rackpulse ./rackpulse

RUN pip install --no-cache-dir -c requirements.lock ".[web]"

ENV RACKPULSE_CONFIG=/app/config.yaml

VOLUME ["/app/data", "/app/config.yaml"]

EXPOSE 8080

CMD ["rackpulse", "serve", "--web", "--host", "0.0.0.0", "--port", "8080"]
