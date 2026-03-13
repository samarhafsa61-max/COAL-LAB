.model small
.stack 100h

.data
num db 57
ten db 10
quotient db ?
remainder db ?

.code
main proc
mov ax, @data
mov ds, ax

mov al, num
mov ah, 0
mov bl, ten
div bl

mov quotient, al
mov remainder, ah

mov ah, 4ch
int 21h

main endp
end main
