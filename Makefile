# Starter Makefile for a PSL1GHT + SDL 1.2 PS3 homebrew project.
# This is a template: adapt SDL paths/libs and package target to your installed ps3dev toolchain.

APP := CLOUDMOON
TITLE_ID := CLDM00001
TARGET := cloudmoon.elf

CC := $(shell ppu-gcc --version >/dev/null 2>&1 && echo ppu-gcc)
ifeq ($(CC),)
CC = ppu-gcc
endif

CFLAGS += -O2 -Wall -Wextra -I$(PSL1GHT)/include
CFLAGS += $(shell sdl-config --cflags 2>/dev/null)
LDFLAGS += $(shell sdl-config --libs 2>/dev/null)

SOURCES := src/main.c
OBJECTS := $(SOURCES:.c=.o)

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $@ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

pkg: $(TARGET)
	@echo "PKG packaging is toolchain-specific. Add your installed PSL1GHT package rules here."
	@echo "Expected final output: $(APP).pkg"

clean:
	rm -f $(OBJECTS) $(TARGET) $(APP).pkg

.PHONY: all pkg clean
