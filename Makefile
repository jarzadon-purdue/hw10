CC = gcc
CFLAGS = -Wall -Wshadow -Wvla -Werror -g -DDEBUG
EXEC = hw10
OBJS = hw10.o main.o

all: $(EXEC)

$(EXEC): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(EXEC)

hw10.o: hw10.c
	$(CC) $(CFLAGS) -c hw10.c

main.o: main.c
	$(CC) $(CFLAGS) -c main.c

test: $(EXEC)
	./$(EXEC) 6 3 > output1
	diff output1 testcases/output_n6_k3
	./$(EXEC) 4 6 > output2
	diff output2 testcases/output_n4_k6
	./$(EXEC) 25 7 > output3
	diff output3 testcases/output_n25_k7

clean:
	rm -f $(EXEC) $(OBJS) output1 output2 output3