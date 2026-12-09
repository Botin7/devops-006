
#!/usr/bin/env bash
set -eu

found=false

for file in ./*.txt; do
  if [ ! -f "$file" ]; then
    echo "No topic files found"
    exit 1
  fi

  found=true
  echo "Checking $file"

  grep -Eq '^Name:[[:space:]]*[^[:space:]]' "$file" || {
    echo "Missing Name: in $file"
    exit 1
  }
done

if [ "$found" = false ]; then
  echo "No topic files found"
  exit 1
fi

echo "All topic checks passed"
