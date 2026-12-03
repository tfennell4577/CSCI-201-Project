    .data
prompt: .asciiz "Enter an integer greater than or equal to 25: "
errmsg: .asciiz "Illegal Number!\n"
space: .asciiz " "
newline: .asciiz "\n"

.text
.globl main

main:
input_loop:
    # Prompt user for input
    li $v0, 4
    la $a0, prompt
    syscall

    li $v0, 5
    syscall

    # Check number validity
    move $t0, $v0
    li $t1, 25
    bge $t0, $t1, valid

    li $v0, 4
    la $a0, errmsg
    syscall
    j input_loop

# Initialization of Fibonacci sequence
valid:
    li $t2, 0
    li $t3, 1
    li $t4, 0

# Fibonacci sequence input_loop
print_loop:
    bge $t4, $t0, finish

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 4
    la $a0, space
    syscall

    addu $t5, $t2, $t3
    move $t2, $t3
    move $t3, $t5

    addi $t4, $t4, 1
    j print_loop

# exit program
finish:
    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall