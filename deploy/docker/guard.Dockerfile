# Offline/file-only CLI. A host installation of kubectl is required for live reads.
FROM python:3.15-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
RUN apt-get update && apt-get upgrade -y --no-install-recommends && rm -rf /var/lib/apt/lists/*
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
WORKDIR /app
COPY services/__init__.py services/image_security.py /app/services/
COPY services/guard/ /app/services/guard/
COPY runtime/__init__.py runtime/image_scans.py /app/runtime/
COPY shared/__init__.py shared/actions.py shared/canonical.py shared/contracts.py /app/shared/
USER 10001:10001
ENTRYPOINT ["python", "-m", "services.guard.cli"]
