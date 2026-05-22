%{
#include "parser.tab.h"
#include <stdio.h>
#include <string.h>

int linea = 1;
%}

%%

"Programa"          { return PROGRAMA; }
"entero"            { return ENTERO; }
"decimal"           { return DECIMAL; }
"doble"             { return DOBLE; }
"caracter"          { return CARACTER; }
"boleano"           { return BOLEANO; }
"verdadero"         { return VERDADERO; }
"falso"             { return FALSO; }
"si"                { return SI; }
"delocontrario"     { return DELOCONTRARIO; }
"mientras"          { return MIENTRAS; }
"casos"             { return CASOS; }
"Caso"              { return CASO; }
"defecto"           { return DEFECTO; }
"parar"             { return PARAR; }
"retornar"          { return RETORNAR; }
"Ingresar"          { return INGRESAR; }
"Imprimir"          { return IMPRIMIR; }

[0-9]+              { return NUMERO; }
\"([^\"\n])*\"      { return CADENA; }

[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

"=="|">="|"<="|"!=" { return OPREL; }
">"|"<"             { return OPREL; }

"+"|"-"|"*"|"/"     { return OPARIT; }

"="                 { return IGUAL; }
";"                 { return PUNTOCOMA; }
","                 { return COMA; }
"."                 { return PUNTO; }
":"                 { return DOSPUNTOS; }
"("                 { return PAR_IZQ; }
")"                 { return PAR_DER; }
"{"                 { return LLAVE_IZQ; }
"}"                 { return LLAVE_DER; }
"["                 { return COR_IZQ; }
"]"                 { return COR_DER; }

[ \t\r]+            { }
\n                  { linea++; }

.                   { printf("Error lexico en linea %d: simbolo no reconocido %s\n", linea, yytext); }

%%

int yywrap() {
    return 1;
}