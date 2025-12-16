#!/bin/bash

echo "🛑 Stopping Comment..."
cd ~/Projects/khalif/khalif-comment || true
docker compose down

echo "🛑 Stopping Dua (Dua Collection)..."
cd ~/Projects/khalif/khalif-product/khalif-dua || true
docker compose down

echo "🛑 Stopping Hadeed (Hadith Collection)..."
cd ~/Projects/khalif/khalif-product/khalif-hadeed || true
docker compose down

echo "🛑 Stopping Al-Quran (Quran Service)..."
cd ~/Projects/khalif/khalif-product/khalif-alquran || true
docker compose down

echo "🛑 Stopping Stories..."
cd ~/Projects/khalif/khalif-product/khalif-stories || true
docker compose down

echo "🛑 Stopping Identify..."
cd ~/Projects/khalif/khalif-identify || true
docker compose down

echo "🛑 Stopping Infra (Database & Redis)..."
cd ~/Projects/khalif/khalif-infra || true
docker compose down

echo "😴 All systems are down. Laptop is safe."
docker ps