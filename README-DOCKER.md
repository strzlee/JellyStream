### **API starten**
```bash
docker-compose up -d streaming-api jellyfin
```

### **Initial-Scrape durchführen** (optional)
```bash
# SerienStream scrapen
docker-compose run --rm scraper-serienstream python3 6_main.py --limit 10
# Aniworld scrapen
docker-compose run --rm scraper-aniworld python3 6_main.py --limit 10
# Oder für vollständigen Scrape (dauert Stunden):
docker-compose run --rm scraper-serienstream python3 6_main.py
```

### **Jellyfin konfigurieren**
- Öffne: `http://localhost:8096`
- Library hinzufügen → TV Shows
- Pfad: `/media/jellystream` oder `/media/aniworld`
- Metadata-Downloads deaktivieren (Performance!)


### **Scraper-Ausführung**
Der Scraper ist **nicht** für 24/7-Betrieb gedacht.
```bash
# Nur bei Bedarf
docker-compose run --rm scraper-serienstream python3 5_updater.py
docker-compose run --rm scraper-aniworld python3 5_updater.py
# Oder nutze ihn mit dem `scraper`-Profil:
docker-compose --profile scraper ...
```

### **Logs kontrollieren**
```bash
docker-compose logs -f streaming-api
docker-compose logs -f jellyfin
docker-compose --profile scraper logs -f
```
