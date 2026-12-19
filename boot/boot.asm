
bits 16
org 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov si, message

print:
    lodsb
    or al, al
    jz halt
    mov ah, 0x0E
    int 0x10
    jmp print

halt:
    cli
    hlt
    jmp halt

message db 'NEXUS OS 1.0', 13, 10
        db 'System boot successful!', 0

times 510-($-$$) db 0
dw 0xAA55
