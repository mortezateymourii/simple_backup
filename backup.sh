#!/usr/bin/env bash
# backup.sh - simple folder backup script

# folders paths

SOURCE_DIR="$HOME/projects"
BACKUP_DIR="$HOME/backups"



# date

DATE=$(date +%F)



# backup file name

BACKUP_FILE="$BACKUP_DIR/projects_backup_$DATE.tar.gz"



# make BACKUP_DIR if not exist

mkdir -p "$BACKUP_DIR"



echo "[$(date)] starting backup from $SOURCE_DIR "



tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .



echo "[$(date)] backup created : $BACKUP_FILE "



find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -delete



echo "[$(date)] older than 7 days backups deleted"
echo "[$(date)] backup process finished"










