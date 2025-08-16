#!/bin/bash
# Script to fetch stock prices and store them in a CSV for SFTP

# ==== Configuration ====
TICKERS=("AAPL" "TSLA" "MSFT")       # Stock tickers
CSV_FILE="stock_prices.csv"          # Output CSV
SFTP_USER="username"
SFTP_HOST="sftp.example.com"
SFTP_DIR="/upload/path"

# ==== Step 1: Create CSV header ====
echo "Ticker,Price,DateTime" > "$CSV_FILE"

# ==== Step 2: Fetch stock prices ====
for TICKER in "${TICKERS[@]}"; do
    # Example using Yahoo Finance API (unofficial JSON endpoint)
    PRICE=$(curl -s "https://query1.finance.yahoo.com/v7/finance/quote?symbols=$TICKER" \
        | jq -r ".quoteResponse.result[0].regularMarketPrice")

    DATE=$(date '+%Y-%m-%d %H:%M:%S')

    # Append to CSV
    echo "$TICKER,$PRICE,$DATE" >> "$CSV_FILE"
done

echo "Stock data saved to $CSV_FILE"

# ==== Step 3: Upload to SFTP ====
sftp $SFTP_USER@$SFTP_HOST <<EOF
cd $SFTP_DIR
put $CSV_FILE
bye
EOF

echo "CSV uploaded to SFTP server: $SFTP_HOST"
