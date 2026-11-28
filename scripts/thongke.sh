#!/bin/bash

echo "=========================================="
echo "   CHUONG TRINH THONG KE SINH VIEN"
echo "=========================================="

FILE="data/sinhvien.txt"
OUTPUT="result/baocao.txt"

if [ -f "$FILE" ]; then
    TONG_SV=$(wc -l < "$FILE")
    echo "Tong so sinh vien: $TONG_SV"
    echo "Danh sach sinh vien:"
    cat "$FILE"

    {
        echo "BAO CAO THONG KE SINH VIEN"
        echo "Thoi gian xuat: $(date '+%d/%m/%Y %H:%M:%S')"
        echo "Tong so sinh vien: $TONG_SV"
        echo "------------------------------------------"
        echo "Danh sach sinh vien:"
        cat "$FILE"
    } > "$OUTPUT"

    echo "------------------------------------------"
    echo "Hoan thanh! Ket qua da duoc ghi vao $OUTPUT"
else
    echo "Loi: Khong tim thay tep $FILE!"
    exit 1
fi
