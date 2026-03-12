.model small
.stack 100h

.data
line1 db 'Full Name: Hafsa Samar $'
line2 db 0Dh,0Ah,'SAP Id: 63496 $'
line3 db 0Dh,0Ah,'Batch: 2025 $'
line4 db 0Dh,0Ah,'Program + Semester: BSSE - Semester 3 $'

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Print Full Name
    mov ah, 09h
    lea dx, line1
    int 21h

    ; Print SAP ID
    mov ah, 09h
    lea dx, line2
    int 21h

    ; Print Batch
    mov ah, 09h
    lea dx, line3
    int 21h

    ; Print Program + Semester
    mov ah, 09h
    lea dx, line4
    int 21h

    ; Wait for key press so screen stays
    mov ah, 01h
    int 21h

    ; Exit program
    mov ah, 4Ch
    int 21h

main endp
end main