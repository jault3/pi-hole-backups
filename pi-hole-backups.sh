#!/bin/bash
set -euo pipefail

BACKUP_BUCKET="<YOUR_BUCKET_NAME>"

echo "$(date) Beginning backup of pi-hole settings"

# check if user is root
if [ "$EUID" -ne 0 ]; then
  echo "$(date) This script must be run as root"
  exit 1
fi

# run the backup
out_file="$(pihole-FTL --teleporter)"

trap 'rm -rf "${out_file}"' EXIT

# copy to gcs
gcloud auth activate-service-account --key-file=/opt/pi-hole-backups/credentials.json
gcloud storage cp ${out_file} gs://${BACKUP_BUCKET}/

# cleanup
echo "$(date) Successfully backed up pi-hole settings to gs://${BACKUP_BUCKET}/${out_file}"
