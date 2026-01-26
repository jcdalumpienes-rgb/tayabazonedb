FROM directus/directus:11.1.0

# Copy existing SQLite database
COPY database.sqlite /data/database.sqlite

# Environment variables
ENV DB_CLIENT=sqlite3
ENV DB_FILENAME=/data/database.sqlite
ENV CORS_ENABLED=true
ENV CORS_ORIGIN=*
ENV HOST=0.0.0.0
ENV PORT=8055

EXPOSE 8055

# ✅ IMPORTANT: start Directus properly
CMD ["directus", "start"]
