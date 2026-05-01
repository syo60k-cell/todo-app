#!/usr/bin/env bash
exit on error
set -o errexit

pip install -r requirements.txt

# データベース作成用のスクリプトを実行
python -c "from app import app, db; with app.app_context(): db.create_all()"