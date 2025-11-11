.data 
str: .asciz  "Enter the first number: %d"
get:.asciz "The op is GET"
delete:.asciz "The op is DELETE\n"
defrag:.asciz "The op is DEFRAGMENTATION \n"
scanFormat: .asciz "%d"
v: .space  1024
nrop: .long 0
codeop: .long 0
nrFisiere: .long 0
desc: .long 0
fileSize: .long 4
divisor: .long 8
pointer1: .long -1
pointer2:.long 0
cat:.long 0
addPrint: .asciz "%d: (%d, %d) \n"
getPrint: .asciz "(%d, %d)\n"
get_desc:.long 0
get_pointer1:.long -1 
get_pointer2:.long 0
op_index:.long 0
var: .long 0
delete_desc:.long 0
.text 

.global main
main:

lea v,%edi 

push $nrop
push $scanFormat
call scanf 
addl $8,%esp

push $0
call fflush
addl $4,%esp 

movl $0,op_index 
op_loop:

push $codeop
push $scanFormat
call scanf 
addl $8,%esp 

cmpl $1,codeop
je ADD

cmpl $2,codeop
je GET 

cmpl $3, codeop
je DELETE 

cmpl $4, codeop
je DEFRAGMENTATION 

jmp exit 

ADD:
push $nrFisiere
push $scanFormat
call scanf 
add $8,%esp 

movl $1,%ebx
addLoop:

movl $-1,pointer1
push $desc
push $scanFormat
call scanf 
add $8,%esp 

push $fileSize
push $scanFormat
call scanf 
add $8,%esp 

movl $0,%esi
movl $0,%edx 
movl fileSize,%eax 
divl divisor
movl %eax,cat
cmpl $0,%edx 
je rest_0 
incl %eax
rest_0:
movl %eax,cat 
cmpl $1,cat 
jle file_increment


check_if_zero:
cmpb $0,(%edi,%esi,1)
jne nonzero
cmpl $-1, pointer1 
jne is_not_minus_one
movl %esi ,pointer1
is_not_minus_one:
movl %esi , pointer2
movl $0, %edx 
addl pointer2, %edx 
incl %edx 
subl pointer1, %edx
cmpl cat,%edx 
je print_add
jmp loop_not_ended
nonzero:
movl $-1, pointer1
movl $0,pointer2

loop_not_ended:
incl %esi 
cmpl $1024,%esi 
jl check_if_zero
movl $0,pointer1
movl $0,pointer2
print_add:
push pointer2
push pointer1
push desc
push $addPrint
call printf
add $16, %esp
push $0
call fflush
addl $4,%esp
movl pointer1,%esi 
cmpl $0,pointer2
je file_increment
setValue:
movl desc,%ecx 
movb %cl,(%edi,%esi,1)
  incl %esi 
cmpl pointer2,%esi 
jle setValue
file_increment:
incl %ebx
cmpl nrFisiere, %ebx
jle addLoop

movl op_index, %ecx 
incl %ecx 
movl %ecx ,op_index
cmpl nrop,%ecx
jl op_loop

jmp exit
GET:
push $get_desc
push $scanFormat
call scanf 
add $8,%esp 
movl $0, %esi 

movl $-1,get_pointer1
movl $0,get_pointer2
movl get_desc,%eax 
get_loop:
cmpb %al,(%edi,%esi,1)
jne not_found
cmpl $-1,get_pointer1 
jne get_pointer1_nonminus
movl %esi,get_pointer1
get_pointer1_nonminus:
movl %esi,get_pointer2 
jmp get_continue
not_found:
cmpl $0,get_pointer2
jne print_get
get_continue:

incl %esi
cmpl $1023, %esi 
jle get_loop
movl $1023,%esi 
cmpb %al,(%edi,%esi,1)
je print_get
movl $0,get_pointer1
movl $0,get_pointer2
print_get:
push get_pointer2
push get_pointer1
push $getPrint 
  call printf
addl $12,%esp 
push $0
call fflush
addl $4,%esp 



movl op_index, %ecx 
incl %ecx 
movl %ecx ,op_index
cmpl nrop,%ecx
jl op_loop


jmp exit

DELETE:
push $delete_desc
push $scanFormat
call scanf 
addl $8,%esp

movl $0,%esi
delete_loop:
movl delete_desc,%eax
cmpb %al,(%edi,%esi,1)
jne delete_loop_inc
movb $0,(%edi,%esi,1)
delete_loop_inc:
incl %esi 
cmpl $1024,%esi 
jl delete_loop

print_arr:
movl $0,%esi 
movl $0,pointer1
movl $0,var 
print_arr_loop:
movl var,%eax 
cmpb %al,(%edi,%esi,1)
je print_arr_continue
print_arr_zero:

cmpb $0,var
je set_p1
movl %esi,%eax 
subl $1,%eax 
push %eax 
push pointer1
push var
push $addPrint
call printf
add $12, %esp
push $0
call fflush
addl $4,%esp
set_p1:

movl %esi,pointer1

print_arr_continue:
movb (%edi,%esi,1),%al 
movl %eax,var
incl %esi
cmpl $1024,%esi 
jl print_arr_loop
subl $1,%esi
cmpb $0,(%edi,%esi,1)
je get_final
push %esi 
push pointer1
push var
push $addPrint
call printf
add $12, %esp
push $0
call fflush
addl $4,%esp

get_final:
movl op_index, %ecx 
incl %ecx 
movl %ecx ,op_index
cmpl nrop,%ecx
jl op_loop

jmp exit

DEFRAGMENTATION:
movl $0,%esi 
defrag_loop:
cmpb $0,(%edi,%esi,1)
jne defrag_continue
movl %esi,%eax 

defrag_find:
cmpb $0,(%edi,%eax,1)
jne check_eax

incl %eax 
cmpl $1024,%eax 
jl defrag_find

check_eax:
cmpl $1023,%eax 
jge defrag_end
cmpb $0,(%edi,%eax,1)
je defrag_end

movl (%edi,%eax,1),%edx 
movb %dl,(%edi,%esi,1)
movb $0,(%edi,%eax,1)

defrag_continue:

incl %esi 
cmpl $1024,%esi 
jl defrag_loop



defrag_end:
movl $0,%eax
movl $6,%ecx 
movb (%edi,%ecx,1),%al

defrag_arr:
movl $0,var
movl $0,%esi 
movl $0,pointer1

defrag_arr_loop:
movl var,%eax 
cmpb %al,(%edi,%esi,1)
je defrag_arr_continue
defrag_arr_zero:

cmpb $0,var
je set_p1_defra
  movl %esi,%eax 
subl $1,%eax 
push %eax 
push pointer1
push var
push $addPrint
call printf
add $12, %esp
push $0
call fflush
addl $4,%esp
set_p1_defra:

movl %esi,pointer1

defrag_arr_continue:

movb (%edi,%esi,1),%al 
movl %eax,var
incl %esi
cmpl $1024,%esi 
jl defrag_arr_loop

movl op_index, %ecx 
incl %ecx 
movl %ecx ,op_index
cmpl nrop,%ecx
jl op_loop




exit:
movl $1, %eax      
xorl %ebx, %ebx    
int $0x80          
