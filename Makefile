CC := gcc
CFLAGS := -std=c11 -Wall -Wextra -Wpedantic -O2 -pthread
TARGET := coffee_sim
SRC := src/coffee_sim.c

.PHONY: all clean part1 part2 check-part1 check-part2

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $(SRC)

part1: $(TARGET)
	./$(TARGET) --part 1 --tmax 60 --smax 5 --freights 6 --seed 304

check-part1:
	sh scripts/check_part1_logs.sh

part2: $(TARGET)
	./$(TARGET) --part 2 --tmax 60 --smax 5 --freights 6 --seed 304

check-part2:
	sh scripts/check_part2_logs.sh

part3: $(TARGET)
	./$(TARGET) --part 3 --tmax 60 --smax 5 --freights 6 --seed 304

check-part3:
	sh scripts/check_part3_logs.sh

part4: $(TARGET)
	./$(TARGET) --part 4 --tmax 60 --smax 5 --freights 6 --seed 304

check-part4:
	sh scripts/check_part4_logs.sh

clean:
	rm -f $(TARGET) *.o src/*.o
