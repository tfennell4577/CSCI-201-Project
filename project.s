    .data
prompt: .asciiz "Enter an integer greater than or equal to 25: "
errmsg: .asciiz "Illegal number!\n"
space: .asciiz " "
newline: .asciiz "\n"

main:
input_loop:
    li $v0, 4
    la $a0, prompt
    syscall
    li $v0, 5
    syscall