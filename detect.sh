#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: detect.sh <image_url>"
  exit 1
fi

URL="$1"

cd /opt/darknet

# 이미지 다운로드
wget -O input.jpg "$URL"

# YOLOv3 객체 검출 실행 (이미지 출력은 필요 없으니 -dont_show 옵션 사용)
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show

# 사용이 끝난 입력 이미지 삭제 (선택)
rm -f input.jpg