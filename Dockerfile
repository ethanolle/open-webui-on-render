FROM python:3.11-slim

# Prevents Python from writing .pyc files and enables unbuffered logs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Install Open WebUI
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir open-webui

# Expose port; Render will inject PORT at runtime
ENV PORT=8080
EXPOSE 8080

# Default to Open WebUI using the provided PORT
CMD ["sh", "-c", "open-webui serve --host 0.0.0.0 --port ${PORT}"]
