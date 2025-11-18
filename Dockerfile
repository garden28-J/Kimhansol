FROM ubuntu:22.04

# apt가 물어보는 거 없이 자동으로 진행되도록 설정
ENV DEBIAN_FRONTEND=noninteractive

# 기본 패키지 설치
RUN apt-get update && \
    apt-get install -y \
        build-essential \
        git \
        wget \
        pkg-config \
        libopencv-dev \
        ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# 작업 디렉토리
WORKDIR /opt

# Darknet 소스코드 가져오기
RUN git clone https://github.com/pjreddie/darknet.git

# Darknet 디렉토리로 이동
WORKDIR /opt/darknet

# CPU 전용 기본 설정으로 그냥 컴파일 (Makefile 손대지 않음)
RUN make

# YOLOv3 weight 파일을 호스트에서 가져오기
COPY yolov3.weights /opt/darknet/yolov3.weights

# 감지용 스크립트 복사
COPY detect.sh /usr/local/bin/detect.sh
RUN chmod +x /usr/local/bin/detect.sh

# 기본 작업 디렉토리
WORKDIR /opt/darknet

# 컨테이너 시작 시 감지 스크립트 실행
ENTRYPOINT ["detect.sh"]