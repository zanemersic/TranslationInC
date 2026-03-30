#include <stdio.h>

#define MONEY 100

void start()
{
    printf("Zacetek programa\n");
}

int main()
{
    start();

    printf("Stanje na racunu: %d\n", MONEY);

#if MONEY < 100
    printf("Trenutno ste revni\n");
#else
    printf("Trenutno ste bogati\n");
#endif

    return 0;
}