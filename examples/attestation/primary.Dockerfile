FROM debian:trixie-slim
RUN apt-get update && \
    apt-get install -y --no-install-recommends python-is-python3 python3-flask libbrotli1 && \
    dpkg --compare-versions "$(dpkg-query -W -f='${Version}' libbrotli1)" ge 1.1.0-2+deb13u1 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY get_attestation.py payload.py /app/
CMD ["python", "payload.py"]