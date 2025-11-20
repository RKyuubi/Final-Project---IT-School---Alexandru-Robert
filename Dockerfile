# 1. Baza: Utilizarea imaginii oficiale Python (slim pentru dimensiune redusă)
FROM python:3.11-slim

# 2. Setează directorul de lucru în container
WORKDIR /app

# 3. Copiază fișierul requirements.txt și instalează dependențele
# Folosim o copie separată pentru a profita de caching-ul Docker (dacă requirements.txt nu se schimbă, nu se re-execută instalarea)
COPY requirements.txt .

# Instalează dependențele.
# Dezactivează caching-ul pip și folosește --no-cache-dir pentru o imagine mai mică.
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copiază restul aplicației în directorul de lucru
# Aceasta include: app.py, models.py, routes.py, și directorul de template-uri/static
COPY . .

# 5. Expune portul pe care rulează Flask-SocketIO (default 5000, așa cum este în app.py)
EXPOSE 5000

# 6. Variabile de Mediu (pentru a fi setate la rulare sau prin .env)
ENV PORT=5000
# ENV SECRET_KEY="..."
# ENV MYSQL_URL="mysql+pymysql://user:pass@host:port/db"

# 7. Comanda de rulare a aplicației
# Utilizează 'python app.py' deoarece app.py include logica de rulare a SocketIO
CMD ["python", "app.py"]