; CSCI 321 - Project  8: Recurrsion
; Author: heathsroms
; Date: 11 / 15 / 2025

;  1.	Implement Euclidean algorithm to find Greatest Common Divisor
;  2.	Implement Euclidean algorithm using Recursive thinking
;  3.	Apply loop
;  4.	Apply recursive thinking
;  5.	Apply Irvine32.inc library
;  6.	Write user defined procedure and call user defined procedure


INCLUDE Irvine32.inc

.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD



.data

; ***Test Data***
testSetA DWORD 5, 24, 11, 432, 26
testSetB DWORD 20, 18, 7, 226, 13
testCount DWORD LENGTHOF testSetA

; ***Strings***
titleMsg BYTE "----Project Eight: Greatest Common Divisor----", 0
testGCD BYTE "Testing Greatest Common Divisor Algorithm...", 0
testRecursion BYTE "Testing Recursive Algorithm...", 0
msg1 BYTE "GCD(", 0
msg2 BYTE ", ", 0
msg3 BYTE ") = ", 0

.code
main PROC

; Load Loop Counter
mov ecx, testCount
mov esi, 0

; GCD Algorithm Test
mov edx, OFFSET testGCD
call WriteString

L1_Test:

; Get Values from arrays
mov eax, testSetA[esi]
mov ebx, testSetB[esi]

; Print "GCD(x, ) = "
mov edx, OFFSET msg1
call WriteString
call WriteDec
mov edx, OFFSET msg2
call WriteString
mov eax, ebx
call WriteDec
mov edx, OFFSET msg3
call WriteString

; Reload original values for the call
mov eax, testSetA[esi]
mov ebx, testSetB[esi]

; call the GCD procedure
push ebx
push eax
call GCD_Algorithm

; Print the result
call WriteDec
call Crlf

add esi, TYPE DWORD
loop L1_Test

; Test Resursive Algorithm
mov ecx, testCount; Reset Loop Counter
mov esi, 0; Reset index

mov edx, OFFSET testRecursion
call WriteString

L2_Recursion:
; Get Values from Arrays
mov eax, testSetA[esi]
mov ebx, testSetB[esi]

; Print "GCD(x, y) = "
mov edx, OFFSET msg1
call WriteString
call WriteDec
mov edx, OFFSET msg2
call WriteString
mov eax, ebx
call WriteDec
mov edx, OFFSET msg3
call WriteString

; Reload original values for the call
mov eax, testSetA[esi]
mov ebx, testSetB[esi]

; Call Recursive Procedure
push ebx
push eax
call GCD_Recursion

; Print Result
call WriteDec
call Crlf

add esi, TYPE DWORD
loop L2_Recursion

call Crlf
INVOKE ExitProcess, 0

main ENDP

GCD_Algorithm PROC
push ebp
mov ebp, esp
push ebx
push edx

mov eax, [ebp + 12]
mov ebx, [ebp + 8]

;Math for x = abs(x)
cmp eax, 0
jge AbsX
neg eax
AbsX:

; y = abs(y)
cmp ebx, 0 
jge AbsY
neg ebx
AbsY:

; Do While Loop
DoWhile:
mov edx, 0
div ebx
mov eax, ebx
mov ebx, edx
cmp ebx, 0
jg DoWhile

pop edx
pop ebx
pop ebp
ret 8

GCD_Algorithm ENDP

GCD_Recursion PROC
push ebp
mov ebp, esp
push edx

mov eax, [ebp + 12]
mov ebx, [ebp + 8]

; x = abs(y)
cmp eax, 0
jge AbsXrec
neg eax

AbsXrec:
; y = abs(y)
cmp ebx, 0 
jge AbsYrec
neg ebx
AbsYrec:
cmp ebx, 0

; If y != 0, jump to Recursion
jne Recursion

jmp Done

Recursion:
mov edx, 0
div ebx

push ebx
push edx
call GCD_Recursion

jmp Done

Done:
pop edx
pop ebp
ret 8
GCD_Recursion ENDP

END main
