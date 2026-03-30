CC = gcc
CFLAGS = -m32 -Wall -Wextra -Werror -Wpedantic #-m64 Ce hocemo zagnat v 64 bitnem nacinu
TARGET = stopnje_prevajanja

all: build run

build: build_o
	$(CC) $(CFLAGS) main.o -o $(TARGET)

#Zazene koncen program
run:
	./$(TARGET)

#Predprocesiranje (main.c -> main.i)
build_i: main.c
	$(CC) $(CFLAGS) -E main.c -o main.i

#Kompilacija (main.i -> main.s)
build_s: build_i
	$(CC) $(CFLAGS) -S main.i -o main.s

#Assembler (main.s -> main.o)
build_o: build_s
	$(CC) $(CFLAGS) -c main.s -o main.o

#Spucamo vse ustvarjene datoteke
clean:
	rm -f $(TARGET) main.i main.s main.o


#sudo apt update && sudo apt install gcc-multilib -- Ce mamo 64 bitni sistem in zelimo zagnat v 32 bitnem nacinu