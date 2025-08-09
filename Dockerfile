FROM ghcr.io/open-webui/open-webui:main

# Render will provide PORT at runtime
ENV PORT=8080
EXPOSE 8080

# Ensure the app binds to the injected port
CMD ["sh", "-c", "open-webui serve --host 0.0.0.0 --port ${PORT}"]
