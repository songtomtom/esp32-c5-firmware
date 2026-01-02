# ESP32-C5 Firmware Makefile

# 포트 자동 감지 (macOS)
PORT ?= $(shell ls /dev/tty.usbserial-* 2>/dev/null | head -1)

# ESP-IDF 환경 설정
SHELL := /bin/bash
IDF_EXPORT := source ~/esp/esp-idf/export.sh > /dev/null 2>&1 &&

.PHONY: build flash monitor clean menuconfig erase fullclean

# 빌드
build:
	$(IDF_EXPORT) idf.py build

# 플래시
flash:
	$(IDF_EXPORT) idf.py -p $(PORT) flash

# 시리얼 모니터
monitor:
	$(IDF_EXPORT) idf.py -p $(PORT) monitor

# 플래시 + 모니터
flash-monitor:
	$(IDF_EXPORT) idf.py -p $(PORT) flash monitor

# 설정 메뉴
menuconfig:
	$(IDF_EXPORT) idf.py menuconfig

# 빌드 파일 삭제
clean:
	$(IDF_EXPORT) idf.py clean

# 전체 삭제
fullclean:
	$(IDF_EXPORT) idf.py fullclean

# 플래시 전체 삭제
erase:
	$(IDF_EXPORT) idf.py -p $(PORT) erase-flash

# 도움말
help:
	@echo "사용 가능한 명령어:"
	@echo "  make build         - 빌드"
	@echo "  make flash         - 플래시"
	@echo "  make monitor       - 시리얼 모니터"
	@echo "  make flash-monitor - 플래시 + 모니터"
	@echo "  make menuconfig    - 설정 메뉴"
	@echo "  make clean         - 빌드 파일 삭제"
	@echo "  make fullclean     - 전체 삭제"
	@echo "  make erase         - 플래시 전체 삭제"
