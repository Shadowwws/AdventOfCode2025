section .rodata
input:
  incbin "1.in"
inputend:

section .data

section .text
global _start
_start:

    mov rsi, input
    mov rbp, rsp
    xor r8, r8
    xor rax, rax
    mov r10, 50
    mov r11, _solve.solveL
    mov r12, _solve.solveR

_solve:
    xor rax, rax
    cmp rsi, inputend
    jge _itoa
    cmp byte [rsi], 'L'
    cmove r9, r11
    cmovne r9, r12

    inc rsi

  .inner:
    imul rax, 10
    movzx rbx, byte [rsi]
    add rax, rbx
    sub rax, 48
    inc rsi
    cmp byte [rsi], 10
    jne .inner
    jmp r9

  .solveR:
    xor rdx, rdx
    add rax, r10
    mov r10, 100
    div r10
    add r8, rax
    mov r10, rdx
    inc rsi
    jmp _solve

  .solveL:
    cmp r10, 0
    jne .solveLl
    dec r8

  .solveLl:
    xor rdx, rdx
    xchg rax, r10
    add rax, 1000
    sub rax, r10
    mov r13, 100
    div r13
    mov r13, 10
    sub r13, rax
    add r8, r13
    mov r10, rdx
    inc rsi
    cmp r10, 0
    jne _solve
    inc r8
    jmp _solve

; Following part from alajpie, just to print the result, pretty fast and independant from the challenge.
_itoa:
    mov rbp, rsp
    mov r10, 10
    sub rsp, 22
                       
    mov byte [rbp-1], 10  
    lea r12, [rbp-2]
    ; r12: string pointer
    mov rax, r8

 .loop:
    xor edx, edx
    div r10
    add rdx, 48
    mov [r12], dl
    dec r12
    cmp r12, rsp
    jne .loop

    mov r9, rsp
    mov r11, 22
 .trim:
    inc r9
    dec r11
    cmp byte [r9], 48
    je .trim

    mov rax, 1
    mov rdi, 1
    mov rsi, r9
    mov rdx, r11
    syscall

    mov rax, 60
    mov rdi, 0
    syscall