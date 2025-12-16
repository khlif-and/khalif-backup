#!/bin/bash

set -e

echo "🚀 Starting Infra (Database & Redis)..."
cd ~/Projects/khalif/khalif-infra
docker compose up -d

echo "⏳ Waiting for database to be ready..."
sleep 5

echo "🚀 Starting Identify (Auth)..."
cd ~/Projects/khalif/khalif-identify
docker compose up -d

echo "🚀 Starting Stories (Main Backend)..."
cd ~/Projects/khalif/khalif-product/khalif-stories
docker compose up -d

echo "🚀 Starting Al-Quran (Quran Service)..."
cd ~/Projects/khalif/khalif-product/khalif-alquran
docker compose up -d

echo "🚀 Starting Hadeed (Hadith Collection)..."
cd ~/Projects/khalif/khalif-product/khalif-hadeed
docker compose up -d

echo "🚀 Starting Dua (Dua Collection)..."
cd ~/Projects/khalif/khalif-product/khalif-dua
docker compose up -d

echo "🚀 Starting Comment (Comment Feature)..."
cd ~/Projects/khalif/khalif-comment
docker compose up -d

echo "✅ All Khalif App systems are running!"
docker ps