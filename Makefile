# sample4all · Kim Schultz · @kimschultz.jpg · kimschultz.com.br · GPL-3.0-or-later
VERSION = 1.0
CC ?= cc
CFLAGS ?= -std=c11 -O2 -Wall -Wextra

test: build/sample4all-test
	./build/sample4all-test

build/sample4all-test: src/sample4all.c src/sample4all.h test/sample4all.c
	mkdir -p build
	$(CC) $(CFLAGS) -Isrc test/sample4all.c src/sample4all.c -lm -o $@

clean:
	rm -rf build
.PHONY: test clean
