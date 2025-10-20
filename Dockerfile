# Use a small official Python base
FROM python:3.11-slim

# Create app dir
WORKDIR /app

# Install runtime dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code (expect entrypoint: app:app)
COPY . .

# Expose the port ECS task will use
ENV PORT=8080
EXPOSE 8080

# Ensure logs go to stdout/stderr for CloudWatch
ENV PYTHONUNBUFFERED=1

# Healthcheck (HTTP on /health)
HEALTHCHECK --interval=15s --timeout=3s --retries=3 \
  CMD curl -f http://localhost:${PORT}/health || exit 1

# Start with Gunicorn (3 workers — adjust for your instance size)
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "3", "app:app"]
