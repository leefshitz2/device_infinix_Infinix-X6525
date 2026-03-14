#!/bin/bash
# Simple extract-files.sh for Infinix X6525

SRC="$1"
if [ -z "$SRC" ]; then
    echo "Usage: $0 <path_to_dump>"
    exit 1
fi

echo "Извлекаем проприетарные файлы из $SRC"

# Создаём папку vendor если её нет
mkdir -p ../../../vendor/infinix/X6525/proprietary

# Читаем список файлов и копируем
while IFS= read -r line; do
    # Пропускаем комментарии и пустые строки
    [[ "$line" =~ ^#.*$ || -z "$line" ]] && continue
    
    # Убираем пробелы
    file=$(echo "$line" | xargs)
    
    src_file="$SRC/$file"
    dst_file="../../../vendor/infinix/X6525/proprietary/$file"
    
    if [ -f "$src_file" ]; then
        mkdir -p "$(dirname "$dst_file")"
        cp -v "$src_file" "$dst_file"
    else
        echo "⚠️ Не найден: $file"
    fi
done < proprietary-files.txt

echo "Готово! Файлы скопированы в vendor/infinix/X6525/proprietary/"
