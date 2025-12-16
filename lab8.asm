.global programa
.data
  iguales:
  .string"los numeros son iguales"
  t1mayor:
   .string"El primer numero es el numero mayor"
  t2mayor:
   .string"El segundo numero es el numero mayor"
    siprimo:
  .string"El numero es primo"
  noprimo:
   .string"El numero no es primo"
.text

programa:
li t1, 0
li t2, 0
li s1, 32

 li a7, 12 
 li a2,10
 ecall
  mv t1,a0
  
   li a7, 12 #esperar input teclado y la guarda en a0 
 li a2,10
 ecall
 mv t2,a0
 
 mv a0,s1
 li a7, 11
ecall
 
beq t1,t2, imprimiret1igualt2
blt t1,t2, t2mejor
bgt t1,t2, t1mejor



finalizar:
li a7, 10
ecall

imprimiret1igualt2:
la a0,iguales
li a7,4
ecall
j programa2

t1mejor:
la a0,t1mayor
li a7,4
ecall
j programa2

t2mejor:
la a0, t2mayor
li a7,4
ecall
j programa2


programa2:

 mv a0,s1
 li a7, 11
ecall

li t1, 0
li t2, 1
li t3, 0
li t4, 0
li t5, 0
li t6, 2

 li a7, 12 
 li a2,10
 ecall
 mv t1,a0

 mv a0,s1
 li a7, 11
ecall

calculo:

div a0, t1,t2 
mul a0,t2,a0
sub a0,t1,a0
mv t3,a0

bgt t2,t1,respuesta
beq t3,t4,suma
addi t2,t2,1
j calculo

suma:
addi t5,t5,1
addi t2,t2,1
j calculo


respuesta:
beq  t5,t6, primo
la a0,noprimo
li a7,4
ecall
j finalizar

primo:
la a0,siprimo
li a7,4
ecall
j finalizar

programa3:

li t1,0
 li t2,0
 li t3,1
 li t4,10
 li t5,1
 li t6,48
 
 li a7, 12 #esperar input teclado y la guarda en a0 
 li a2,10
 ecall
 mv t1,a0
 
  
 li a7, 12 #esperar input teclado y la guarda en a0 
 li a2,10
 ecall
 mv t2,a0
 
 num1:
 
 blt t1,t3,num2
 add t2,t2,t4
 sub t1,t1,t5
 j num1
 
 num2:

