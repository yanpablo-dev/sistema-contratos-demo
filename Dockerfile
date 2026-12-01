# Demonstração online (Render ou qualquer hospedagem com Docker).
# Chromium gera os PDFs; as fontes Liberation e Carlito substituem Arial e Calibri.
FROM python:3.12-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends chromium fonts-liberation fonts-crosextra-carlito fonts-dejavu-core \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
# empresas fictícias e documentos de exemplo, gerados uma vez na construção da imagem
RUN python gerar_exemplos.py
ENV CONTRATOS_DEMO_ONLINE=1 PYTHONUNBUFFERED=1 PORT=8765
EXPOSE 8765
CMD ["python", "servidor.py", "--sem-navegador"]
