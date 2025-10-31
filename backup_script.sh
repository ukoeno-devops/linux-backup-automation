#!/bin/bash
# Master Backup & Restore Script with Cron
# Usage: ./site_manager.sh backup
#        ./site_manager.sh restore
#        ./site_manager.sh install-cron

BACKUP_DIR="/home/ec2-user/backups"
SOURCE_DIR="/home/ec2-user/website"
DATE=$(date +%F)

# Create backup directory if it doesn't exist
mkdir -p $BACKUP_DIR

# Function to create backup
backup_site() {
    if [ ! -d "$SOURCE_DIR" ]; then
        echo "❌ Source directory $SOURCE_DIR does not exist."
        exit 1
    fi

    BACKUP_FILE="$BACKUP_DIR/website_backup_$DATE.tar.gz"
    tar -czvf $BACKUP_FILE -C /home/ec2-user website
    echo "✅ Backup completed successfully: $BACKUP_FILE"

    # Delete backups older than 7 days
    find $BACKUP_DIR -type f -mtime +7 -delete
}

# Function to restore backup
restore_site() {
    LATEST_BACKUP=$(ls -t $BACKUP_DIR/website_backup_*.tar.gz 2>/dev/null | head -n 1)

    if [ -z "$LATEST_BACKUP" ]; then
        echo "❌ No backup found in $BACKUP_DIR."
        exit 1
    fi

    # Ensure website directory exists
    mkdir -p $SOURCE_DIR

    tar -xzvf $LATEST_BACKUP -C /home/ec2-user/ --strip-components=3
    echo "✅ Website restored successfully from $LATEST_BACKUP"
}

# Function to install cron job
install_cron() {
    CRON_JOB="0 2 * * * /home/ec2-user/site_manager.sh backup >> /home/ec2-user/backups/cron.log 2>&1"
    (crontab -l 2>/dev/null | grep -v -F "$CRON_JOB"; echo "$CRON_JOB") | crontab -
    echo "✅ Cron job installed: daily backup at 2:00 AM"
}

# Main logic
case "$1" in
    backup)
        backup_site
        ;;
    restore)
        restore_site
        ;;
    install-cron)
        install_cron
        ;;
    *)
        echo "Usage: $0 {backup|restore|install-cron}"
        exit 1
        ;;
esac
