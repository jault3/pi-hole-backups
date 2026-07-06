# Pi-hole Backups

Simple example of how to run daily backups of pi-hole configuration to a GCS bucket. Storage location could be swapped out with a few lines.

* Create a GCS bucket to hold the backups
    * I recommend creating lifecycle rules to remove objects after some amount of time to avoid excess storage costs
* Create a GCP service account
* Grant `Storage Object Creator` to the SA
* Create a JSON SA key file for the SA
* Place the SA key in `/opt/pi-hole-backups/credentials.json` as the `root` user
* Run `chmod 600 /opt/pi-hole-backups/credentials.json` to restrict to the `root` user only
* Copy the `pi-hole-backups.sh` script to `/opt/pi-hole-backups/pi-hole-backups.sh` as the `root` user
    * Make sure to set the `BACKUP_BUCKET` variable at the top of the script to your GCS bucket name
* Run `chmod 700 /opt/pi-hole-backups/pi-hole-backups.sh` to make the script executable and restrict to the `root` user only
* [Install `gcloud`](https://docs.cloud.google.com/sdk/docs/install-sdk#deb), if not already installed
* Add `0 3 * * * /opt/pi-hole-backups/pi-hole-backups.sh >> /opt/pi-hole-backups/cron-output.log 2>&1` to the root user's crontab (run `crontab -e` as `root`)
* Set up logrotate by copying `pi-hole-backups-cron` to `/etc/logrotate.d/pi-hole-backups-cron`
    * Configure the settings as needed if you need different retention
