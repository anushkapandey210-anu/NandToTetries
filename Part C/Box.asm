// Box.asm - Nand2Tetris Capstone, K = 45
// Draw a black box while a key is pressed.
// Clear the box when the key is released.

// Starting row = 45
// Height = 20 rows
// Width = 48 pixels = 3 screen words
// Starting address = 16384 + (32 * 45) = 17824

(LOOP)
    @KBD
    D=M
    @DRAW
    D;JGT
    @CLEAR
    0;JMP

(DRAW)
    @17824
    D=A
    @addr
    M=D

    @20
    D=A
    @rows
    M=D

(DRAW_ROW)
    @addr
    A=M
    M=-1

    @addr
    M=M+1
    @addr
    A=M
    M=-1

    @addr
    M=M+1
    @addr
    A=M
    M=-1

    @30
    D=A
    @addr
    M=D+M

    @rows
    M=M-1
    D=M
    @DRAW_ROW
    D;JGT

    @LOOP
    0;JMP

(CLEAR)
    @17824
    D=A
    @addr
    M=D

    @20
    D=A
    @rows
    M=D

(CLEAR_ROW)
    @addr
    A=M
    M=0

    @addr
    M=M+1
    @addr
    A=M
    M=0

    @addr
    M=M+1
    @addr
    A=M
    M=0

    @30
    D=A
    @addr
    M=D+M

    @rows
    M=M-1
    D=M
    @CLEAR_ROW
    D;JGT

    @LOOP
    0;JMP