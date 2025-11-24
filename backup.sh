# KOMPONEN 1: MEncari file berdasarkan extensi
EXt="txt"
SOURCE_DIR="/home/ansarhalidi/backup-project"
TIMESTAMP=$(date +"&Y-%m-%d_%H-%M-%S")
echo "[$TIMESTAMP] Mencari file *.$EXT di $SOURCE_DIR ..."
FOUND_FILES=$(find "$SOURCE_DIR" -type f -name "*.$EXT")
if [ -z "$FOUND_FILES" ]; then 
echo "[$TIMESTAMP] Tidak ada file .$EXT ditemukan. proses backup dihentikan."
exit 1
fi

# KOMPONEN 2: KoMPRESI FILE MENGGUNAKAN TAR DAN GZIP
BACKUP_NAME="Backup_${TIMESTAMP}.tar.gz"
tar -czf "$BACKUP_NAME" $FOUND_FILES
iF [ $? -ne 0 ]; then
echo "[$TIMESTAMP] ERROR: Gagal mengompresi file."
exit 1
fi

# KOMPONEN 3: Memindahkan file backup ke direktori khusus
BACKUP_DIR="/home/ansarhalidi/backup-project/backups"
mv "$BACKUP_NAME" "$BACKUP_DIR/"
echo "[$TIMESTAMP] Backup berhasil disimpan di: $BACKUP_DIR/$BACKUP_NAME"

# KOMPONEN 4: Membuat log aktifitas backup
LOG_FILE="home/ansarhalidi/backup-project/logs/backup.log"
echo "[$TIMESTAMP] Backup file .$EXT dimulai..." >> "$LOG_FILE"
echo "[$TIMESTAMP] File yang ditemukan: " >> "$LOG_FILE"
echo "$FOUND_FILES" >> "$LOG_FILE"
echo "[$TIMESTAMP] Backup disimpan sebagai $BACKUP_DIR/$BACKUP_NAME" >> "$LOG_FILE"

#KOMPONEN 5: Notifikasi sederhana (berhasil / gagal)
if [ $? -q 0 ]; then
echo "[$TIMESTAMP] Backup selesai!"
echo "[$TIMESTAMP] Backup berhasil." >> "$LOG_FILE"
echo "[$TIMESTAMP] Backup gagal!" 
echo "[$TIMESTAMP] Backup gagal." >> "$LOG_FILE"
fi  
