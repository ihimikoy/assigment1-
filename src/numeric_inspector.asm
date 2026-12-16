section .data
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37
    MULTIPLIER equ 3

section .bss
    temp_byte_value     resq 1
    temp_word_value     resq 1
    temp_dword_value    resq 1
    temp_qword_value    resq 1
    temp_first_number   resq 1
    temp_second_number  resq 1
    add_result          resq 1
    sub_result          resq 1
    imul_result         resq 1
    div_quotient        resq 1
    div_remainder       resq 1
    signed_add_result   resq 1

section .text
    global main

main:
    movzx rax, byte [rel byte_value]
    mov [rel temp_byte_value], rax

    movzx rax, word [rel word_value]
    mov [rel temp_word_value], rax

    mov eax, dword [rel dword_value]
    mov [rel temp_dword_value], rax

    mov rax, [rel qword_value]
    mov [rel temp_qword_value], rax

    mov rax, [rel first_number]
    mov [rel temp_first_number], rax
    mov rax, [rel second_number]
    mov [rel temp_second_number], rax

    mov rax, [rel first_number]
    add rax, [rel second_number]
    mov [rel add_result], rax

    mov rax, [rel first_number]
    sub rax, [rel second_number]
    mov [rel sub_result], rax

    mov rax, [rel first_number]
    imul rax, MULTIPLIER
    mov [rel imul_result], rax

    mov rax, [rel first_number]
    xor rdx, rdx
    mov rcx, [rel second_number]
    div rcx
    mov [rel div_quotient], rax
    mov [rel div_remainder], rdx

    mov rax, [rel signed_number]
    add rax, [rel second_number]
    mov [rel signed_add_result], rax

    xor eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
