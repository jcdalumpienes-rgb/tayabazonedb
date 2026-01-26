FROM directus/directus:11.1.0

USER root

# Create data directory
RUN mkdir -p /data

# Copy existing SQLite database
COPY database.sqlite /data/database.sqlite

# Optional: copy uploads if meron
# COPY uploads /directus/uploads

ENV DB_CLIENT=sqlite3
ENV DB_FILENAME=/data/database.sqlite
ENV CORS_ENABLED=true
ENV CORS_ORIGIN=*

EXPOSE 8055

CMD ["node", "cli.js"]
