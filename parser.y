%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int linea;
extern FILE *yyin;

void yyerror(const char *s);
%}

%token PROGRAMA ENTERO DECIMAL DOBLE CARACTER BOLEANO
%token VERDADERO FALSO
%token SI DELOCONTRARIO MIENTRAS CASOS CASO DEFECTO PARAR RETORNAR
%token INGRESAR IMPRIMIR
%token ID NUMERO CADENA
%token OPREL OPARIT IGUAL
%token PUNTOCOMA COMA PUNTO DOSPUNTOS
%token PAR_IZQ PAR_DER LLAVE_IZQ LLAVE_DER COR_IZQ COR_DER

%%

programa:
      PROGRAMA ID PAR_IZQ PAR_DER LLAVE_IZQ sentencias LLAVE_DER
    | funciones_programa PROGRAMA ID PAR_IZQ PAR_DER LLAVE_IZQ sentencias LLAVE_DER
    ;

funciones_programa:
      funciones_programa funcion_o_procedimiento
    | funcion_o_procedimiento
    ;

funcion_o_procedimiento:
      funcion
    | procedimiento
    ;

funcion:
    tipo ID PAR_IZQ parametros_opcionales PAR_DER LLAVE_IZQ sentencias LLAVE_DER
    ;

procedimiento:
    ID PAR_IZQ parametros_opcionales PAR_DER LLAVE_IZQ sentencias LLAVE_DER
    ;

parametros_opcionales:
      parametros
    |
    ;

parametros:
      tipo ID
    | parametros COMA tipo ID
    ;

sentencias:
    sentencias sentencia
    |
    ;

sentencia:
      declaracion
    | asignacion
    | impresion
    | lectura
    | condicion
    | ciclo_mientras
    | estructura_casos
    | retorno
    | PARAR PUNTOCOMA
    ;

declaracion:
      tipo ID PUNTOCOMA
    | tipo ID COR_IZQ NUMERO COR_DER PUNTOCOMA
    | tipo ID COR_IZQ lista_numeros COR_DER PUNTOCOMA
    ;

tipo:
      ENTERO
    | DECIMAL
    | DOBLE
    | CARACTER
    | BOLEANO
    ;

lista_numeros:
      NUMERO
    | lista_numeros COMA NUMERO
    ;

asignacion:
      ID IGUAL expresion PUNTOCOMA
    | ID IGUAL INGRESAR PAR_IZQ parametro PAR_DER PUNTOCOMA
    ;

lectura:
    INGRESAR PAR_IZQ parametro PAR_DER PUNTOCOMA
    ;

impresion:
    IMPRIMIR PAR_IZQ lista_parametros PAR_DER PUNTOCOMA
    ;

lista_parametros:
      parametro
    | lista_parametros COMA parametro
    | lista_parametros PUNTO parametro
    ;

parametro:
      ID
    | NUMERO
    | CADENA
    | VERDADERO
    | FALSO
    ;

condicion:
      SI PAR_IZQ expresion OPREL expresion PAR_DER LLAVE_IZQ sentencias LLAVE_DER
    | SI PAR_IZQ expresion OPREL expresion PAR_DER LLAVE_IZQ sentencias LLAVE_DER DELOCONTRARIO LLAVE_IZQ sentencias LLAVE_DER
    ;

ciclo_mientras:
    MIENTRAS PAR_IZQ expresion OPREL expresion PAR_DER LLAVE_IZQ sentencias LLAVE_DER
    ;

estructura_casos:
    CASOS ID LLAVE_IZQ lista_casos defecto_opcional LLAVE_DER
    ;

lista_casos:
      lista_casos caso
    | caso
    ;

caso:
    CASO NUMERO DOSPUNTOS sentencias
    ;

defecto_opcional:
      DEFECTO DOSPUNTOS sentencias
    |
    ;

retorno:
    RETORNAR PAR_IZQ expresion PAR_DER PUNTOCOMA
    ;

expresion:
      parametro
    | expresion OPARIT expresion
    ;

%%

extern char *yytext;

void yyerror(const char *s) {
    printf("Error sintactico en linea %d cerca de '%s'\n", linea, yytext);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            printf("No se pudo abrir el archivo de entrada\n");
            return 1;
        }
    }

    if (yyparse() == 0) {
        printf("Compilacion correcta\n");
    }

    return 0;
}