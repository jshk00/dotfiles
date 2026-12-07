#! /usr/bin/env bash

set -o pipefail
set -o errexit
set -o nounset

repo=$1
shift
dirs=("$@")

# Derive the clone folder from the URL: .../owner/repo.git -> repo
# split by '/' print last field --> find .git replace with nothing
name=$(echo "$repo" | awk -F/ '{print $NF}' | sed 's|\.git$||')

if [[ -e $name ]]; then
  echo "Error: '$name' already exists" >&2
  exit 1
fi

# sparse checkout with git 2.27+
git clone --filter=blob:none --sparse "$repo" "$name"
cd "$name"
git sparse-checkout set --cone -- "${dirs[@]}"
git sparse-checkout list
