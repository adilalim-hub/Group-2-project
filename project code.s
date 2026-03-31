
.data
array: .word 10, 20, 30, 40, 50, 60, 70, 80

.text
main:
    la t0, array       # Base address of data
    li t1, 8           # Number of elements
    li t2, 0           # Sum register
    li t3, 0           # Loop counter

loop:
    # --- THE MEMORY CENTRIC STAGE ---
    lw t4, 0(t0)       # Access memory: Triggers Tag comparison
    
    add t2, t2, t4     # ALU operation
    addi t0, t0, 4     # Step to next word (4 bytes)
    addi t3, t3, 1     # Increment counter
    blt t3, t1, loop   # Branch back to loop
    
    mv a0, t2          # Move the sum (360) into a0 for printing
    li a7, 1           # System call 1 is "Print Integer"
    ecall              # The number 360 will now appear in the console!

    # End of Execution
    li a7, 10          
    ecall