# Utiliser une image Python
FROM python:3.11-slim

# Créer le dossier de travail
WORKDIR /app

# Copier les fichiers
COPY api_Yshop.py ./
COPY modele-Yshop.joblib ./
COPY requirements.txt ./

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Lancer l’application avec Uvicorn
CMD ["uvicorn", "api_iris:app", "--host", "0.0.0.0", "--port", "8000"]
