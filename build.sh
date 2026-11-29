#!/usr/bin/env bash
set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --noinput
python manage.py migrate --noinput

if [ "$LOAD_SAMPLE_DATA" = "true" ]; then
  python manage.py loaddata fixtures/category.json
  python manage.py loaddata fixtures/product.json
fi

python manage.py createsuperuser --noinput || true
