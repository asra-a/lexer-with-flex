%{
#include <stdio.h>
#include <stdlib.h>

int token_count = 0;
%}

DIGIT         [0-9]
LETTER        [A-Za-z]
INTEGER       {DIGIT}+
FLOAT         {DIGIT}+\.{DIGIT}+
IDENTIFIER    {LETTER}({LETTER}|{DIGIT}|_)*
OPERATOR      (==|!=|<=|>=|\+=|-=|\*=|/=|%=|&&|\|\||\+\+|--|[+\-*/%=<>!])
SYMBOLS       [;,{}():]
IF            if
FOR           for
WHILE         while
ELSE          else
CLASS         class
RETURN        return 

%%

{IF}          { printf("Identified IF\n"); token_count++; }
{FOR}         { printf("Identified FOR\n"); token_count++; }
{WHILE}       { printf("Identified WHILE\n"); token_count++; }
{ELSE}        { printf("Identified ELSE\n"); token_count++; }
{CLASS}       { printf("Identified CLASS\n"); token_count++; }
{RETURN}      { printf("Identified RETURN\n"); token_count++; }
{FLOAT}       { printf("Identified FLOAT\n"); token_count++; }
{INTEGER}     { printf("Identified INTEGER\n"); token_count++; }
{IDENTIFIER}  { printf("Identified IDENTIFIER\n"); token_count++; }
{OPERATOR}    { printf("Identified OPERATOR\n"); token_count++; }
{SYMBOLS}     { printf("Identified SYMBOLS\n"); token_count++; }
[ \t\n]+      { }
.             { printf("Unknown character\n"); }

%%

int yywrap()
{
    return 1;
}
int main(int argc, char **argv) {
    yylex();
    printf("Total tokens Identified: %d\n", token_count);
    return 0;
}
