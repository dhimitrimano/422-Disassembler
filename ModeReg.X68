*-----------------------------------------------------------
* BEHOLD: THE FRUITS OF MY LABOR
* 68K DISASSEMBLER VERSION 1
* PROGRAMMED BY DHIMITRI MANO
*-----------------------------------------------------------

CR      EQU     $0D
LF      EQU     $0A

START   ORG     $1000

***MAIN: Main program
MAIN    LEA     splash_TEXT_CHROMA_TITLE,A1
        MOVE.B  #13,D0
        TRAP    #15
BEGIN   MOVE.L  #13,D0
        LEA     EntStrt,A1
        TRAP    #15
        LEA     InputBf,A1
        MOVE.L  #2,D0
        TRAP    #15
CONT1   LEA     InputBf,A6
        JSR     BitTurn
        CMP.L   #6,D1
        BEQ     CONT12
        LEA     EntInv,A1
        MOVE.B  #13,D0
        TRAP    #15
        BRA     BEGIN
CONT12  MOVE.L  D7,OneAdd
CONT2   MOVE.L  #13,D0
        LEA     EntEnd,A1
        TRAP    #15
        LEA     InputBf,A1
        MOVE.L  #2,D0
        TRAP    #15
CONT3   LEA     InputBf,A6
        JSR     BitTurn
        CMP.L   #6,D1
        BEQ     CONT31
        LEA     EntInv,A1
        MOVE.B  #13,D0
        TRAP    #15
        BRA     CONT2
CONT31  MOVE.L  D7,EndAdd
        MOVE.L  OneAdd,D6
        CMP.L   D7,D6
        BHI     BEGIN
        MOVE.B  #0,IndNum
        MOVEA.L OneAdd,A3
        MOVEA.L EndAdd,A4
LOOPST  MOVE.L  A3,D0
        MOVE.L  A4,D1
        ADDI.L  #1,D1
        CMP.L   D0,D1
        BLE     LOOPEND

        MOVE.L  A3,CurrAdd
        MOVE.B  (A3),D1
        ROL.W   #8,D1
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        MOVE.W  D1,C16Bt1
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        ROL.W   #8,D1
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        MOVE.W  D1,C16Bt2
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        ROL.W   #8,D1
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        MOVE.W  D1,C16Bt3
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        ROL.W   #8,D1
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        MOVE.W  D1,C16Bt4
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        ROL.W   #8,D1
        ADDA.L  #1,A3
        MOVE.B  (A3),D1
        MOVE.W  D1,C16Bt5
        ADDA.L  #1,A3

        JSR     INSDEC

        SUBA.L  #8,A3
        MOVE.L  #0,D0
        MOVE.B  ExtraBt,D0
        MULU.W  #2,D0
        ADDA.L  D0,A3

        ADDI.B  #1,IndNum
        CMP.B   #24,IndNum
        BLE     LOOPST
        MOVE.B  #0,IndNum
        MOVE.L  #13,D0
        LEA     Cont,A1
        TRAP    #15
        LEA     InputBf,A1
        MOVE.L  #2,D0
        TRAP    #15
        BRA     LOOPST
LOOPEND LEA     DoMore,A1
        MOVE.L  #13,D0
        TRAP    #15
        LEA     InputBf,A1
        MOVE.L  #2,D0
        TRAP    #15
        CMP.L   #1,D1
        BEQ     CONT4
        LEA     EntNR,A1
        MOVE.B  #13,D0
        TRAP    #15
        BRA     LOOPEND
CONT4   LEA     InputBf,A1
        CMP.B   #'y',(A1)
        BEQ     BEGIN
        CMP.B   #'n',(A1)
        BEQ     ENDING
        CMP.L   #1,D1
        BEQ     CONT4
        LEA     EntNR,A1
        MOVE.B  #13,D0
        TRAP    #15
        BRA     LOOPEND
        JSR     INSDEC
        
ENDING  LEA     Goodbye,A1
        MOVE.B  #13,D0
        TRAP    #15
        TRAP    #14


***INSDEC: Decodes the instruction
INSDEC  MOVE.L  #0,D0
        MOVE.L  #0,D1
        MOVE.L  #0,D2
        MOVE.W  #0,ImDat
        MOVE.B  #0,ExtraBt
        MOVE.B  #' ',OpSize
        LEA     OpCode,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        LEA     ModRegS,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        LEA     ModRegD,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        LEA     PRNTBUF,A6
BUFCLR  MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        CMP.B   #0,(A6)
        BNE     BUFCLR
        MOVE.W  C16Bt1,D0
        ANDI.W  #%1000000000000000,D0
        CMP.L   #0,D0
        BHI     Z1XXXXXXXXXXXXXXX
Z0XXXXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0100000000000000,D0
        CMP.L   #0,D0
        BHI     Z01XXXXXXXXXXXXXX
Z00XXXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        LEA     OpCode,A1
        MOVE.B  #'M',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'O',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'V',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'E',(A1)
        ADDA.L  #1,A1
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0011000000000000,D0
        CMP.L   #%0001000000000000,D0
        BEQ     ZMOVEB
        CMP.L   #%0011000000000000,D0
        BEQ     ZMOVEW
        CMP.L   #%0010000000000000,D0
        BEQ     ZMOVEL
        JSR     ERRORPT
        RTS
ZMOVER3 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  #0,MdRgNum
        JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.B   #1,D0
        BEQ     ZMOVER1
        JSR     ERRORPT
        RTS
ZMOVER1 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        MOVE.B  D0,OpReg
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000111000000,D0
        ROR.W   #6,D0
        MOVE.B  D0,OpMode
        CMP.L   #1,D0
        BEQ     ZMOVEA
        CMP.L   #7,D0
        BEQ     ZMOVE1
ZMOVER2 MOVE.B  #1,MdRgNum
        JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.B   #1,D0
        BEQ     ZMOVER4
        JSR     ERRORPT
        RTS
ZMOVER4 JSR     PRINTR1
        RTS

ZMOVEB  MOVE.B  #'B',OpSize
        BRA     ZMOVER3

ZMOVEW  MOVE.B  #'W',OpSize
        BRA     ZMOVER3

ZMOVEL  MOVE.B  #'L',OpSize
        BRA     ZMOVER3

ZMOVEA  MOVE.B  #'A',(A1)
        MOVE.B  OpSize,D0
        CMP.B   #'B',D0
        BNE     ZMOVER2
        JSR     ERRORPT
        RTS

ZMOVE1  MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZMOVER2
        JSR     ERRORPT
        RTS

Z1XXXXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0100000000000000,D0
        CMP.L   #0,D0
        BHI     Z11XXXXXXXXXXXXXX
Z10XXXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0010000000000000,D0
        CMP.L   #0,D0
        BEQ     Z100XXXXXXXXXXXXX
        JSR     ERRORPT
        RTS
Z100XXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0001000000000000,D0
        CMP.L   #0,D0
        BHI     Z1001XXXXXXXXXXXX
Z1000XXXXXXXXXXXX
        LEA     OpCode,A0
        MOVE.B  #'O',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'R',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        MOVE.B  D0,D1
        ADDI.B  #'0',D1
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000100000000,D0
        CMP.W   #0,D0
        BEQ     Z1000XXX1XXXXXXXX
        LEA     ModRegS,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  D1,(A1)
        MOVE.B  #1,MdRgNum
ZORR1   MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011000000,D0
        CMP.W   #%0000000000000000,D0
        BEQ     ZORB
        CMP.W   #%0000000001000000,D0
        BEQ     ZORW
        CMP.W   #%0000000010000000,D0
        BEQ     ZORL
        JSR     ERRORPT
        RTS
ZORR2   MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  MdRgNum,D1
        CMP.B   #1,D1
        BEQ     ZORDES
        MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BEQ     Z1110ER
ZORR3   JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.L   #0,D0
        BEQ     Z1110ER
        JSR     PRINTR1
        RTS

Z1000XXX1XXXXXXXX
        LEA     ModRegD,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  D1,(A1)
        MOVE.B  #0,MdRgNum
        BRA     ZORR1

ZORB    MOVE.B  #'B',OpSize
        BRA     ZORR2

ZORW    MOVE.B  #'W',OpSize
        BRA     ZORR2

ZORL    MOVE.B  #'L',OpSize
        BRA     ZORR2

ZORDES  MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BLE     Z1110ER
        CMP.B   #7,D0
        BNE     ZORR3
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZORR3
        JSR     ERRORPT
        RTS

Z1001XXXXXXXXXXXX
        LEA     OpCode,A0
        MOVE.B  #'S',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'U',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'B',(A0)
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        MOVE.B  D0,D1
        ADDI.B  #'0',D1
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000100000000,D0
        CMP.W   #0,D0
        BEQ     Z1001XXX1XXXXXXXX
        LEA     ModRegS,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  D1,(A1)
        MOVE.B  #1,MdRgNum
ZSUBR1  MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011000000,D0
        CMP.W   #%0000000000000000,D0
        BEQ     ZSUBB
        CMP.W   #%0000000001000000,D0
        BEQ     ZSUBW
        CMP.W   #%0000000010000000,D0
        BEQ     ZSUBL
        JSR     ERRORPT
        RTS
ZSUBR2  MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  MdRgNum,D1
        CMP.B   #0,D1
        BEQ     ZSUBR3
        MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BLE     Z0111ER
        CMP.B   #7,D0
        BNE     ZSUBR3
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZSUBR3
        JSR     ERRORPT
        RTS

ZSUBR3  JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.L   #0,D0
        BEQ     Z1110ER
        JSR     PRINTR1
        RTS

Z1001XXX1XXXXXXXX
        LEA     ModRegD,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  D1,(A1)
        MOVE.B  #0,MdRgNum
        BRA     ZSUBR1

ZSUBB   MOVE.B  #'B',OpSize
        BRA     ZSUBR2

ZSUBW   MOVE.B  #'W',OpSize
        BRA     ZSUBR2

ZSUBL   MOVE.B  #'L',OpSize
        BRA     ZSUBR2


Z11XXXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0010000000000000,D0
        CMP.L   #0,D0
        BHI     Z111XXXXXXXXXXXXX
Z110XXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0001000000000000,D0
        CMP.L   #0,D0
        BHI     ZADD
Z1100XXXXXXXXXXXXX
        LEA     OpCode,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'N',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        MOVE.B  D0,D1
        ADDI.B  #'0',D1
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000100000000,D0
        CMP.W   #0,D0
        BEQ     Z1100XXX1XXXXXXXX
        LEA     ModRegS,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  D1,(A1)
        MOVE.B  #1,MdRgNum
ZANDR1  MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011000000,D0
        CMP.W   #%0000000000000000,D0
        BEQ     ZANDB
        CMP.W   #%0000000001000000,D0
        BEQ     ZANDW
        CMP.W   #%0000000010000000,D0
        BEQ     ZANDL
        JSR     ERRORPT
        RTS
ZANDR2  MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  MdRgNum,D1
        CMP.B   #1,D1
        BEQ     ZANDDES
        MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BEQ     Z1110ER
ZANDR3  JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.L   #0,D0
        BEQ     Z1110ER
        JSR     PRINTR1
        RTS

Z1100XXX1XXXXXXXX
        LEA     ModRegD,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  D1,(A1)
        MOVE.B  #0,MdRgNum
        BRA     ZANDR1

ZANDB   MOVE.B  #'B',OpSize
        BRA     ZANDR2

ZANDW   MOVE.B  #'W',OpSize
        BRA     ZANDR2

ZANDL   MOVE.B  #'L',OpSize
        BRA     ZANDR2

ZANDDES MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BLE     Z1110ER
        CMP.B   #7,D0
        BNE     ZANDR3
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZANDR3
        JSR     ERRORPT
        RTS

Z111XXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0001000000000000,D0
        CMP.L   #0,D0
        BEQ     Z1110XXXXXXXXXXXX
        JSR     ERRORPT
        RTS

Z1110XXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000100000000,D0
        LEA     OpCode,A0
        ADDA.L  #1,A0
        ADDA.L  #1,A0
        CMP.L   #0,D0
        BHI     Z1110XXX1XXXXXXXX
        MOVE.B  #'R',(A0)
Z1110R1 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011000000,D0
        CMP.L   #0,D0
        BEQ     Z1110B
        CMP.L   #%0000000001000000,D0
        BEQ     Z1110W
        CMP.L   #%0000000010000000,D0
        BEQ     Z1110L
        CMP.L   #%0000000011000000,D0
        BEQ     Z1110XXXX11XXXXXX
Z1110R2 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000100000,D0
        LEA     ModRegS,A1
        CMP.L   #0,D0
        BEQ     Z1110XXXXXX1XXXXX
        MOVE.B  #'D',(A1)
Z1110R3 ADDA.L  #1,A1
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        ADDI    #'0',D0
        MOVE.B  D0,(A1)
        MOVE.W  C16Bt1,D0
        LEA     OpCode,A1
        ANDI.W  #%0000000000011000,D0
        CMP.L   #%0000000000000000,D0
        BEQ     Z1110AA
        CMP.L   #%0000000000001000,D0
        BEQ     Z1110AL
        CMP.L   #%0000000000010000,D0
        BEQ     Z1110AR
        JSR     ERRORPT
        RTS
        
Z1110R4 LEA     ModRegD,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        ADDI    #'0',D0
        MOVE.B  D0,(A1)
        JSR     PRINTR1
        RTS

Z1110XXXXXX1XXXXX
        MOVE.B  #'#',(A1)
        BRA     Z1110R3

Z1110B  MOVE.B  #'B',OpSize
        BRA     Z1110R2

Z1110W  MOVE.B  #'W',OpSize
        BRA     Z1110R2

Z1110L  MOVE.B  #'L',OpSize
        BRA     Z1110R2

Z1110AA MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'S',(A1)
        BRA     Z1110R4

Z1110AL MOVE.B  #'L',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'S',(A1)
        BRA     Z1110R4

Z1110AR MOVE.B  #'R',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'O',(A1)
        BRA     Z1110R4        

Z1110XXXX11XXXXXX
        MOVE.B  #'W',OpSize
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        LEA     OpCode,A1
        CMP.L   #0,D0
        BEQ     Z1110000011
        CMP.L   #1,D0
        BEQ     Z1110001011
        CMP.L   #3,D0
        BEQ     Z1110011011
        JSR     ERRORPT
        RTS
Z1110B1 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  #0,MdRgNum
        MOVE.B  OpMode,D0
        CMP.L   #1,D0
        BLE     Z1110ER
        CMP.L   #111,D0
        BEQ     Z1110B2
Z1110B3 JSR     ModeReg
        MOVE.B  MdRgVal,D0
        CMP.L   #0,D0
        BEQ     Z1110ER
        JSR     PRINTR1
        RTS

Z1110ER JSR     ERRORPT
        RTS

Z1110B2 MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     Z1110B3
        JSR     ERRORPT
        RTS

Z1110000011
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'S',(A1)
        BRA     Z1110B1

Z1110001011
        MOVE.B  #'L',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'S',(A1)
        BRA     Z1110B1

Z1110011011
        MOVE.B  #'R',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'O',(A1)
        BRA     Z1110B1


Z1110XXX1XXXXXXXX
        MOVE.B  #'L',(A0)
        BRA     Z1110R1

Z01XXXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0010000000000000,D0
        CMP.L   #0,D0
        BHI     Z011XXXXXXXXXXXXX
Z010XXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0001000000000000,D0
        CMP.L   #0,D0
        BHI     Z0101XXXXXXXXXXXX
Z0100XXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        CMP.W   #%0100111001110101,D0
        BEQ     ZRTS
        CMP.W   #%0100111001110001,D0
        BEQ     ZNOP
        ANDI.W  #%1111111111000000,D0
        CMP.W   #%0100111010000000,D0
        BEQ     ZJSR
        MOVE.W  C16Bt1,D0
        ANDI.W  #%1111111100000000,D0
        CMP.W   #%0100011000000000,D0
        BEQ     ZNOT
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000001110000000,D0
        CMP.W   #%0000000010000000,D0
        BEQ     ZMOVEM
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000111000000,D0
        CMP.W   #%0000000111000000,D0
        BEQ     ZLEA
        JSR     ERRORPT
        RTS

Z0101XXXXXXXXXXXX
        LEA     OpCode,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'Q',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        LEA     ModRegS,A1
        MOVE.B  #'#',(A1)
        ADDA.L  #1,A1
        CMP.B   #0,D0
        BEQ     ADDQ8
ADDQ8R  ADDI    #'0',D0
        MOVE.B  D0,(A1)
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000100000000,D0
        CMP.W   #0,D0
        BNE     Z1110ER
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011000000,D0
        CMP.W   #%0000000000000000,D0
        BEQ     ZADDQB
        CMP.W   #%0000000001000000,D0
        BEQ     ZADDQW
        CMP.W   #%0000000010000000,D0
        BEQ     ZADDQL
        JSR     ERRORPT
        RTS
ZADDQR1 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.B   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  #1,MdRgNum
        JSR     ModeReg
        MOVE.B  MdRgVal,D0
        CMP.L   #1,D0
        BNE     Z1110ER
        JSR     PRINTR1
        RTS

ADDQ8   MOVE.B  #8,D0
        BRA     ADDQ8R

ZADDQB  MOVE.B  #'B',OpSize
        BRA     ZADDQR1

ZADDQW  MOVE.B  #'W',OpSize
        BRA     ZADDQR1

ZADDQL  MOVE.B  #'L',OpSize
        BRA     ZADDQR1

ZADD    LEA     OpCode,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        MOVE.B  D0,D1
        MOVE.W  C16Bt1,D0
        ADDI.B  #'0',D1
        ANDI.W  #%0000000111000000,D0
        ROR.W   #6,D0
        CMP.L   #0,D0
        BEQ     ZADD000
        CMP.L   #1,D0
        BEQ     ZADD001
        CMP.L   #2,D0
        BEQ     ZADD010
        CMP.L   #3,D0
        BEQ     ZADD011
        CMP.L   #4,D0
        BEQ     ZADD100
        CMP.L   #5,D0
        BEQ     ZADD101
        CMP.L   #6,D0
        BEQ     ZADD110
        CMP.L   #7,D0
        BEQ     ZADD111
ZADDR1  MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.B   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  MdRgNum,D1
        CMP.B   #0,D1
        BEQ     ZADDR2
        MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BLE     Z0111ER
        CMP.B   #7,D0
        BNE     ZADDR2
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BEQ     Z0111ER
ZADDR2  JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.B   #0,D0
        BEQ     Z0111ER
        JSR     PRINTR1
        RTS

ZADD000 MOVE.B  #'B',OpSize
        LEA     ModRegD,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #0,MdRgNum
        BRA     ZADDR1

ZADD001 MOVE.B  #'W',OpSize
        LEA     ModRegD,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #0,MdRgNum
        BRA     ZADDR1

ZADD010 MOVE.B  #'L',OpSize
        LEA     ModRegD,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #0,MdRgNum
        BRA     ZADDR1

ZADD011 MOVE.B  #'A',(A0)
        MOVE.B  #'W',OpSize
        LEA     ModRegD,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #0,MdRgNum
        BRA     ZADDR1

ZADD100 MOVE.B  #'B',OpSize
        LEA     ModRegS,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #1,MdRgNum
        BRA     ZADDR1

ZADD101 MOVE.B  #'W',OpSize
        LEA     ModRegS,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #1,MdRgNum
        BRA     ZADDR1

ZADD110 MOVE.B  #'L',OpSize
        LEA     ModRegS,A0
        MOVE.B  #'D',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #1,MdRgNum
        BRA     ZADDR1

ZADD111 MOVE.B  #'A',(A0)
        MOVE.B  #'L',OpSize
        LEA     ModRegD,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        MOVE.B  D1,(A0)
        MOVE.B  #0,MdRgNum
        BRA     ZADDR1

Z011XXXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0001000000000000,D0
        CMP.L   #0,D0
        BHI     Z0111XXXXXXXXXXXX

Z0110XXXXXXXXXXXX
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011111111,D0
        CMP.L   #0,D0
        BEQ     Z0110ZR
        MOVE.W  D0,ImDat
        MOVE.B  #'B',OpSize
Z0110RT MOVE.W  C16Bt1,D0
        LEA     OpCode,A6
        MOVE.B  #'B',(A6)
        ADDA.L  #1,A6
        ANDI.W  #%1111111100000000,D0
        CMP.L   #%0110111000000000,D0
        BEQ     Z01101110XXXXXXXX
        CMP.L   #%0110111100000000,D0
        BEQ     Z01101111XXXXXXXX
        CMP.L   #%0110011100000000,D0
        BEQ     Z01100111XXXXXXXX
        CMP.L   #%0110000000000000,D0
        BEQ     Z01100000XXXXXXXX
        JSR     ERRORPT
        RTS

Z0110ZR MOVE.B  #'W',OpSize
        MOVE.W  C16Bt2,D0
        MOVE.W  D0,ImDat
        MOVE.B  ExtraBt,D0
        ADDI.B  #1,D0
        MOVE.B  D0,ExtraBt
        BRA     Z0110RT

Z01101110XXXXXXXX
        MOVE.B  #'G',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'T',(A6)
        ADDA.L  #1,A6
        BRA     B0110CN

Z01101111XXXXXXXX
        MOVE.B  #'L',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'E',(A6)
        ADDA.L  #1,A6
        BRA     B0110CN

Z01100111XXXXXXXX
        MOVE.B  #'E',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'Q',(A6)
        ADDA.L  #1,A6
        BRA     B0110CN

Z01100000XXXXXXXX
        MOVE.B  #'R',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        BRA     B0110CN

B0110CN MOVE.W  ImDat,D1
        CMP.B   #'B',OpSize
        BNE     B0110C1
        MOVE.W  ImDat,D1
        ANDI.W  #%0000000010000000,D1
        CMP.W   #128,D1
        BEQ     B0110C2
        MOVE.L  #0,D1
        MOVE.W  ImDat,D1
        ANDI.W  #%01111111,D1
        ADD.L   CurrAdd,D1
B0110CR ADD.L   #2,D1
        LEA     ModRegS,A6
        MOVE.B  #'$',(A6)
        ADDA.L  #1,A6
        MOVE.L  #0,D7
        MOVE.W  D1,D7
        MOVE.L  D7,TmpNum
        JSR     HexTurn
        JSR     PRINTR1
        RTS

B0110C1 MOVE.W  ImDat,D1
        ANDI.W  #%1000000000000000,D1
        CMP.W   #%1000000000000000,D1
        BEQ     B0110C3
        MOVE.L  #0,D1
        MOVE.W  ImDat,D1
        ANDI.W  #%0111111111111111,D2
        ADD.L   CurrAdd,D1
        BRA     B0110CR

B0110C2 MOVE.L  #0,D2
        MOVE.W  ImDat,D2
        MOVE.L  #$100,D1
        SUB.L   D2,D1
        MOVE.L  D1,D2
        MOVE.L  CurrAdd,D1
        SUB.L   D2,D1
        BRA     B0110CR

B0110C3 MOVE.L  #0,D2
        MOVE.W  ImDat,D2
        MOVE.L  #$10000,D1
        SUB.L   D2,D1
        MOVE.L  D1,D2
        MOVE.L  CurrAdd,D1
        SUB.L   D2,D1
        BRA     B0110CR

Z0111XXXXXXXXXXXX
        LEA     OpCode,A6
        MOVE.B  #'M',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'O',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'V',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'E',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'Q',(A6)
        ADDA.L  #1,A6
        MOVE.B  #0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        MOVE.B  D0,OpReg
        MOVE.B  #1,MdRgNum
        JSR     MODEREG
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000100000000,D0
        CMP.L   #0,D0
        BNE     Z0111ER
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011111111,D0
        MOVE.W  D0,ImDat
        MOVE.L  D0,TmpNum
        MOVE.L  D0,D7
        LEA     ModRegS,A6
        MOVE.B  #'#',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'$',(A6)
        ADDA.L  #1,A6
        JSR     HEXTURN2
        JSR     PRINTR1
        RTS

Z0111ER JSR     ERRORPT
        RTS

ZNOP    LEA     TmpCool,A6
        MOVE.L  CurrAdd,D7
        MOVE.L  D7,TmpNum
        JSR     HEXTURN
        LEA     TmpCool,A1
        MOVE.L  #14,D0
        TRAP    #15
        LEA     OpCode,A0
        MOVE.B  #'N',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'O',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'P',(A0)
        LEA     OpCode,A1
        MOVE.L  #13,D0
        TRAP    #15
        RTS

ZRTS    LEA     TmpCool,A6
        MOVE.L  CurrAdd,D7
        MOVE.L  D7,TmpNum
        JSR     HEXTURN
        LEA     TmpCool,A1
        MOVE.L  #14,D0
        TRAP    #15
        LEA     OpCode,A0
        MOVE.B  #'R',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'T',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'S',(A0)
        LEA     OpCode,A1
        MOVE.L  #13,D0
        TRAP    #15
        RTS

ZJSR    LEA     OpCode,A0
        MOVE.B  #'J',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'S',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'R',(A0)
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.B   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  #0,MdRgNum
        MOVE.B  OpMode,D0
        CMP.B   #2,D0
        BEQ     ZJSR1
        CMP.B   #7,D0
        BNE     Z1110ER
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BEQ     Z1110ER
ZJSR1   JSR     ModeReg
        MOVE.B  MdRgVal,D0
        CMP.B   #1,D0
        BNE     Z1110ER
        JSR     PRINTR1
        RTS

ZNOT    LEA     OpCode,A0
        MOVE.B  #'N',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'O',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'T',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000011000000,D0
        CMP.B   #%0000000000000000,D0
        BEQ     ZNOTB
        CMP.B   #%0000000001000000,D0
        BEQ     ZNOTW
        CMP.B   #%0000000010000000,D0
        BEQ     ZNOTL
        JSR     ERRORPT
        RTS

ZNOT1   MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.B   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  #0,MdRgNum
        MOVE.B  OpMode,D0
        CMP.B   #1,D0
        BEQ     Z1110ER
        CMP.B   #7,D0
        BEQ     ZNOTZ
ZNOT2   JSR     ModeReg
        MOVE.B  MdRgVal,D0
        CMP.B   #1,D0
        BNE     Z1110ER
        JSR     PRINTR1
        RTS

ZNOTZ   MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZNOT2
        JSR     PRINTR1
        RTS

ZNOTB   MOVE.B  #'B',OpSize
        BRA     ZNOT1

ZNOTW   MOVE.B  #'W',OpSize
        BRA     ZNOT1

ZNOTL   MOVE.B  #'L',OpSize
        BRA     ZNOT1        

ZLEA    LEA     OpCode,A0
        MOVE.B  #'L',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'E',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        LEA     ModRegD,A0
        MOVE.B  #'A',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000111000000000,D0
        ROL.W   #7,D0
        ADDI.B  #'0',D0
        MOVE.B  D0,(A0)
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  OpMode,D0
        CMP.L   #2,D0
        BNE     ZLEACK

ZLEAR1  MOVE.B  #0,MdRgNum
        JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.B   #1,D0
        BNE     Z1110ER
        JSR     PRINTR1
        RTS

ZLEACK  CMP.L   #7,D0
        BNE     Z1110ER
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZLEAR1
        JSR     ERRORPT
        RTS

ZMOVEM  LEA     MovemBf,A0
MBUFCLR MOVE.B  #' ',(A0)
        ADDA.L  #1,A0
        CMP.B   #0,(A0)
        BNE     MBUFCLR
        LEA     OpCode,A0
        MOVE.B  #'M',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'O',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'V',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'E',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'M',(A0)
        ADDA.L  #1,A0
        MOVE.B  #'.',(A0)
        ADDA.L  #1,A0
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000001000000,D0
        CMP.W   #0,D0
        BHI     ZMOVEML
        MOVE.B  #'W',(A0)
        MOVE.B  #'W',OpSize
ZMOVEM1 MOVE.W  C16Bt1,D0
        ANDI.W  #%0000010000000000,D0
        CMP.W   #0,D0
        BNE     ZMOVEMD
        MOVE.B  #1,MdRgNum
ZMOVEM2 MOVE.B  #1,ExtraBt
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000111000,D0
        ROR.W   #3,D0
        MOVE.B  D0,OpMode
        MOVE.W  C16Bt1,D0
        ANDI.W  #%0000000000000111,D0
        MOVE.B  D0,OpReg
        MOVE.B  OpMode,D0
        CMP.L   #2,D0
        BNE     ZMOVEMC

ZMOVEM3 JSR     MODEREG
        MOVE.B  MdRgVal,D0
        CMP.B   #1,D0
        BNE     Z1110ER
ZMVMLST LEA     ModRegD,A0
        MOVE.W  C16Bt2,D0
        CMP.W   #0,D0
        BEQ     Z1110ER
        LEA     MovemBf,A1
        SUBA.L  #1,A1
        CMP.B   #'-',(A0)
        BEQ     ZMVMBWS
ZMVM000 ANDI.W  #%1000000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM001
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'7',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM001 MOVE.W  C16Bt2,D0
        ANDI.W  #%0100000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM002
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'6',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM002 MOVE.W  C16Bt2,D0
        ANDI.W  #%0010000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM003
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'5',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM003 MOVE.W  C16Bt2,D0
        ANDI.W  #%0001000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM004
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'4',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM004 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000100000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM005
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'3',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM005 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000010000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM006
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'2',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM006 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000001000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM007
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'1',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM007 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000000100000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM008
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'0',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM008 MOVE.W  C16Bt2,D0
        ANDI.B  #%10000000,D0
        CMP.B   #0,D0
        BEQ     ZMVM009
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'7',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM009 MOVE.W  C16Bt2,D0
        ANDI.B  #%01000000,D0
        CMP.B   #0,D0
        BEQ     ZMVM010
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'6',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM010 MOVE.W  C16Bt2,D0
        ANDI.B  #%00100000,D0
        CMP.B   #0,D0
        BEQ     ZMVM011
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'5',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM011 MOVE.W  C16Bt2,D0
        ANDI.B  #%00010000,D0
        CMP.B   #0,D0
        BEQ     ZMVM012
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'4',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM012 MOVE.W  C16Bt2,D0
        ANDI.B  #%00001000,D0
        CMP.B   #0,D0
        BEQ     ZMVM013
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'3',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM013 MOVE.W  C16Bt2,D0
        ANDI.B  #%00000100,D0
        CMP.B   #0,D0
        BEQ     ZMVM014
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'2',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM014 MOVE.W  C16Bt2,D0
        ANDI.B  #%00000010,D0
        CMP.B   #0,D0
        BEQ     ZMVM015
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'1',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM015 MOVE.W  C16Bt2,D0
        ANDI.B  #%00000001,D0
        CMP.B   #0,D0
        BEQ     ZMVMPR1
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'0',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVMPR1 MOVE.B  #' ',(A1)
        MOVE.B  MdRgNum,D0 
        CMP.B   #0,D0
        BEQ     ZMVMPRD

ZMVMPRS JSR     PRINTR2
        RTS
ZMVMPRD JSR     PRINTR3
        RTS

ZMOVEML MOVE.B  #'L',(A0)
        MOVE.B  #'L',OpSize
        BRA     ZMOVEM1

ZMOVEMD MOVE.B  #0,MdRgNum
        BRA     ZMOVEM2

ZMOVEMC MOVE.B  MdRgNum,D1
        CMP.B   #1,D1
        BEQ     ZMVMCD
        BRA     ZMVMCS

ZMVMCD  CMP.L   #4,D0
        BEQ     ZMOVEM3
        CMP.L   #7,D0
        BNE     Z1110ER
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZMOVEM3
        JSR     ERRORPT
        RTS

ZMVMCS  CMP.L   #3,D0
        BEQ     ZMOVEM3
        CMP.L   #7,D0
        BNE     Z1110ER
        MOVE.B  OpReg,D0
        CMP.B   #4,D0
        BNE     ZMOVEM3
        JSR     ERRORPT
        RTS

ZMVMBWS ANDI.W  #%1000000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM101
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'0',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM101 MOVE.W  C16Bt2,D0
        ANDI.W  #%0100000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM102
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'1',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM102 MOVE.W  C16Bt2,D0
        ANDI.W  #%0010000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM103
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'2',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM103 MOVE.W  C16Bt2,D0
        ANDI.W  #%0001000000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM104
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'3',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM104 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000100000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM105
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'4',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM105 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000010000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM106
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'5',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM106 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000001000000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM107
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'6',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM107 MOVE.W  C16Bt2,D0
        ANDI.W  #%0000000100000000,D0
        CMP.W   #0,D0
        BEQ     ZMVM108
        ADDA.L  #1,A1
        MOVE.B  #'D',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'7',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM108 MOVE.W  C16Bt2,D0
        ANDI.B  #%10000000,D0
        CMP.B   #0,D0
        BEQ     ZMVM109
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'0',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM109 MOVE.W  C16Bt2,D0
        ANDI.B  #%01000000,D0
        CMP.B   #0,D0
        BEQ     ZMVM110
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'1',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM110 MOVE.W  C16Bt2,D0
        ANDI.B  #%00100000,D0
        CMP.B   #0,D0
        BEQ     ZMVM111
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'2',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM111 MOVE.W  C16Bt2,D0
        ANDI.B  #%00010000,D0
        CMP.B   #0,D0
        BEQ     ZMVM112
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'3',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM112 MOVE.W  C16Bt2,D0
        ANDI.B  #%00001000,D0
        CMP.B   #0,D0
        BEQ     ZMVM113
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'4',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM113 MOVE.W  C16Bt2,D0
        ANDI.B  #%00000100,D0
        CMP.B   #0,D0
        BEQ     ZMVM114
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'5',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM114 MOVE.W  C16Bt2,D0
        ANDI.B  #%00000010,D0
        CMP.B   #0,D0
        BEQ     ZMVM115
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'6',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
ZMVM115 MOVE.W  C16Bt2,D0
        ANDI.B  #%00000001,D0
        CMP.B   #0,D0
        BEQ     ZMVMPR1
        ADDA.L  #1,A1
        MOVE.B  #'A',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'7',(A1)
        ADDA.L  #1,A1
        MOVE.B  #'/',(A1)
        BRA     ZMVMPR1
        

***MODEREG: Subroutine that reads mode and register
MODEREG LEA     TempLoc,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        ADD.L   #1,A6
        MOVE.B  #' ',(A6)
        LEA     TempLoc,A6
        MOVE.B  #1,MdRgVal
        MOVE.B  OpMode,D7
        ANDI.B  #%00000100,D7
        CMP.B   #0,D7
        BHI     OPM1XX
        MOVE.B  OpMode,D7
        ANDI.B  #%00000010,D7
        CMP.B   #0,D7
        BHI     OPM01X
        MOVE.B  OpMode,D7
        ANDI.B  #%00000001,D7
        CMP.B   #0,D7
        BHI     OPM001
        MOVE.B  #'D',(A6)
        ADDA.L  #1,A6
        MOVE.B  OpReg,D6
        ADDI.B  #'0',D6
        MOVE.B  D6,(A6)
        ADDA.L  #1,A6
        BRA     MDRGEND

OPM01X  MOVE.B  OpMode,D7
        ANDI.B  #%00000001,D7
        CMP.B   #0,D7
        BHI     OPM011
        MOVE.B  #'(',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        MOVE.B  OpReg,D6
        ADDI.B  #'0',D6
        MOVE.B  D6,(A6)
        ADDA.L  #1,A6
        MOVE.B  #')',(A6)
        ADDA.L  #1,A6
        BRA     MDRGEND

OPM011  MOVE.B  #'(',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        MOVE.B  OpReg,D6
        ADDI.B  #'0',D6
        MOVE.B  D6,(A6)
        ADDA.L  #1,A6
        MOVE.B  #')',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'+',(A6)
        ADDA.L  #1,A6
        BRA     MDRGEND

OPM001  MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        MOVE.B  OpReg,D6
        ADDI.B  #'0',D6
        MOVE.B  D6,(A6)
        ADDA.L  #1,A6
        MOVE.B  OpSize,D5
        CMP.B   #'B',D5
        BNE     MDRGEND
        JSR     ERRORPT
        RTS
        
OPM1XX  MOVE.B  OpMode,D7
        ANDI.B  #%00000011,D7
        CMP.B   #3,D7
        BEQ     OPM111 
        CMP.B   #0,D7
        BEQ     OPM100
        MOVE.B  #0,MdRgVal
        RTS

OPM100  MOVE.B  #'-',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'(',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        MOVE.B  OpReg,D6
        ADDI.B  #'0',D6
        MOVE.B  D6,(A6)
        ADDA.L  #1,A6
        MOVE.B  #')',(A6)
        ADDA.L  #1,A6
        BRA     MDRGEND

MDRGEND LEA     TempLoc,A6
        CMP.B   #1,MdRgNum
        BEQ     TLMdRgD
        LEA     ModRegS,A5
TLMdRgR CMP.B   #0,(A6)
        BEQ     TLMdRg2
        MOVE.B  (A6),(A5)
        ADDA.L  #1,A5
        ADDA.L  #1,A6
        CMP.B   #' ',(A6)
        BNE     TLMdRgR
TLMdRg2 RTS

TLMdRgD LEA     ModRegD,A5
        BRA     TLMdRgR

OPM111  MOVE.B  OpReg,D7
        ANDI.B  #%00000111,D7
        CMP.B   #4,D7
        BEQ     OM1R100
        CMP.B   #1,D7
        BEQ     OM1R001
        CMP.B   #0,D7
        BEQ     OM1R000
        MOVE.B  #0,MdRgVal               
        RTS

OM1R100 MOVE.B  #'#',(A6)
        MOVE.B  #0,TempBt
        ADDA.L  #1,A6
        MOVE.B  OpSize,D7
        CMP.B   #'L',D7
        BEQ     OM1R001
        MOVE.B  #'$',(A6)
        ADDA.L  #1,A6
        MOVE.B  #1,TempBt
        JSR     HEXREAD
        MOVE.B  OpSize,D7
        CMP.B   #'B',D7
        BNE     MDRGEND
        MOVE.L  TmpNum,D7
        CMP.L   #255,D7
        BLE     MDRGEND
        MOVE.B  #0,MdRgVal
        RTS


OM1R000 MOVE.B  #'$',(A6)
        ADDA.L  #1,A6
        MOVE.B  #1,TempBt
OM1R000R
        JSR     HEXREAD
        BRA     MDRGEND

OM1R001 MOVE.B  #'$',(A6)
        ADDA.L  #1,A6
        MOVE.B  #2,TempBt
        BRA     OM1R000R
        

***HEXREAD: Reads bits and turns them into hex
HEXREAD MOVE.B  #1,MdRgVal
        CMP.B   #0,ExtraBt
        BEQ     HEXRD0
        CMP.B   #1,ExtraBt
        BEQ     HEXRD1
HEXRD2  CMP.B   #1,TempBt
        BLE     HXRTM02
        MOVE.W  C16Bt4,D7
        ROL.L   #8,D7
        ROL.L   #8,D7
        MOVE.W  C16Bt5,D7
        ADDI.B  #2,ExtraBt
        MOVE.L  D7,TmpNum
HXRM0R2 JSR     HexTurn
        RTS

HXRTM02 MOVE.L  #0,D7
        MOVE.W  C16Bt4,D7
        MOVE.L  D7,TmpNum
        JSR     IMMCHCK
        CMP.B   #1,MdRgVal
        BEQ     HXRM02R
        RTS
HXRM02R ADDI.B  #1,ExtraBt
        BRA     HXRM0R2


HEXRD0  CMP.B   #1,TempBt
        BLE     HXRTM00
        MOVE.W  C16Bt2,D7
        ROL.L   #8,D7
        ROL.L   #8,D7
        MOVE.W  C16Bt3,D7
        ADDI.B  #2,ExtraBt
        MOVE.L  D7,TmpNum
HXRM0R0 JSR     HexTurn
        RTS

HXRTM00 MOVE.L  #0,D7
        MOVE.W  C16Bt2,D7
        MOVE.L  D7,TmpNum
        JSR     IMMCHCK
        CMP.B   #1,MdRgVal
        BEQ     HXRM00R
        RTS
HXRM00R ADDI.B  #1,ExtraBt
        BRA     HXRM0R0

HEXRD1  CMP.B   #1,TempBt
        BLE     HXRTM01
        MOVE.W  C16Bt3,D7
        ROL.L   #8,D7
        ROL.L   #8,D7
        MOVE.W  C16Bt4,D7
        MOVE.L  D7,TmpNum
        ADDI.B  #2,ExtraBt

HXRM0R1 JSR     HexTurn
        RTS

HXRTM01 MOVE.L  #0,D7
        MOVE.W  C16Bt3,D7
        MOVE.L  D7,TmpNum
        JSR     IMMCHCK
        CMP.B   #1,MdRgVal
        BEQ     HXRM01R
        RTS
HXRM01R ADDI.B  #1,ExtraBt
        BRA     HXRM0R1


IMMCHCK MOVE.B  TempBt,D6
        CMP.B   #0,D6
        BNE     IMMCK0R
        
IMMCK1  MOVE.B  OpSize,D6
        CMP.B   #'B',D6
        BEQ     IMMCKB
        CMP.B   #'W',D6
        BEQ     IMMCKW
        CMP.B   #'L',D6
        BEQ     IMMCK0R
        RTS
IMMCKB  CMP.L   #$000000FF,D7
        BLE     IMMCK0R
        MOVE.B  #0,MdRgVal
        RTS
IMMCKW  CMP.L   #$0000FFFF,D7
        BLE     IMMCK0R
        MOVE.B  #0,MdRgVal
IMMCK0R RTS

***HEXTURN: Turns binary numbers into hexadecimal
HexTurn ANDI.L  #%11110000000000000000000000000000,D7
        ROL.L   #4,D7
        JSR     HexChar
        MOVE.L  TmpNum,D7
        ANDI.L  #%00001111000000000000000000000000,D7
        ROL.L   #8,D7
        JSR     HexChar
        MOVE.L  TmpNum,D7
        ANDI.L  #%00000000111100000000000000000000,D7
        ROL.L   #8,D7
        ROL.L   #4,D7
        JSR     HexChar
        MOVE.L  TmpNum,D7
        ANDI.L  #%00000000000011110000000000000000,D7
        ROL.L   #8,D7
        ROL.L   #8,D7
        JSR     HexChar
HexTN1  MOVE.L  TmpNum,D7
        ANDI.L  #%00000000000000001111000000000000,D7
        ROR.L   #8,D7
        ROR.L   #4,D7
        JSR     HexChar
        MOVE.L  TmpNum,D7
        ANDI.L  #%00000000000000000000111100000000,D7
        ROR.L   #8,D7
        JSR     HexChar
HexTN2  MOVE.L  TmpNum,D7
        ANDI.L  #%00000000000000000000000011110000,D7
        ROR.L   #4,D7
        JSR     HexChar
        MOVE.L  TmpNum,D7
        ANDI.L  #%00000000000000000000000000001111,D7
        JSR     HexChar
        RTS

HexChar CMP.B   #9,D7
        BHI     HexLet
        ADDI.B  #'0',D7
        MOVE.B  D7,(A6)
        ADDA.L  #1,A6
        RTS

HexLet  ADDI.B  #'7',D7
        MOVE.B  D7,(A6)
        ADDA.L  #1,A6
        RTS

HexTurn4
        MOVE.L  #0,D7
        BRA     HexTN1

HexTurn2
        MOVE.L  #0,D7
        BRA     HexTN2

***BITTURN: Turns hexadecimal strings into numbers
BitTurn MOVE.L  #0,D7
        JSR     BitChar
        CMP.B   #6,D1
        BNE     BitTEr
        ROL.L   #4,D7
        JSR     BitChar
        CMP.B   #6,D1
        BNE     BitTEr
        ROL.L   #4,D7
        JSR     BitChar
        CMP.B   #6,D1
        BNE     BitTEr
        ROL.L   #4,D7
        JSR     BitChar
        CMP.B   #6,D1
        BNE     BitTEr
        ROL.L   #4,D7
        JSR     BitChar
        CMP.B   #6,D1
        BNE     BitTEr
        ROL.L   #4,D7
        JSR     BitChar
        CMP.B   #6,D1
        BNE     BitTEr
        RTS

BitChar CMP.B   #'9',(A6)
        BHI     BitLet
        CMP.B   #'/',(A6)
        BLE     BitTEr
        SUBI.B  #'0',(A6)
        ADD.B   (A6),D7
        ADDA.L  #1,A6
        RTS

BitLet  CMP.B   #'F',(A6)
        BHI     BitTEr
        SUBI.B  #'7',(A6)
        ADD.B   (A6),D7
        ADDA.L  #1,A6
        RTS

BitTEr  MOVE.B  #5,D1
        RTS

***PRINTR#: Prints
PRINTR1 MOVE.L  #0,TmpNum
        LEA     OpCode,A1
PRNTR10 ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR10
        CMP.B   #' ',OpSize
        BEQ     PRNTR19
        MOVE.B  #'.',(A1)
        ADDA.L  #1,A1
        MOVE.B  OpSize,D1
        MOVE.B  D1,(A1)
PRNTR19 LEA     OpCode,A1
        MOVE.L  CurrAdd,D7
        MOVE.L  D7,TmpNum
        LEA     PRNTBUF,A6
        JSR     HEXTURN
        MOVE.L  #0,TmpNum
        LEA     PRNTBUF,A0
        ADDA.L  #10,A0
PRNTR11 MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        ADDI.L  #1,TmpNum
        CMP.L   #8,TmpNum
        BNE     PRNTR11
        LEA     ModRegS,A1
PRNTR12 CMP.B   #0,(A1)
        BEQ     PRNTR13
        MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR12
PRNTR13 MOVE.B  #',',(A0)
        ADDA.L  #1,A0
        LEA     ModRegD,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR14
        SUBA.L  #1,A0
        MOVE.B  #' ',(A0)
        BRA     PRNTR15
PRNTR14 CMP.B   #0,(A1)
        BEQ     PRNTR15
        MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR14
PRNTR15 LEA     PRNTBUF,A1
        MOVE.L  #13,D0
        TRAP    #15
        RTS

PRINTR2 MOVE.L  #0,TmpNum
        LEA     OpCode,A1
PRNTR20 ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR20
PRNTR29 LEA     OpCode,A1
        MOVE.L  CurrAdd,D7
        MOVE.L  D7,TmpNum
        LEA     PRNTBUF,A6
        JSR     HEXTURN
        MOVE.L  #0,TmpNum
        LEA     PRNTBUF,A0
        ADDA.L  #10,A0
PRNTR21 MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        ADDI.L  #1,TmpNum
        CMP.L   #8,TmpNum
        BNE     PRNTR21
        LEA     MovemBf,A1
PRNTR22 CMP.B   #0,(A1)
        BEQ     PRNTR23
        MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR22
PRNTR23 MOVE.B  #',',(A0)
        ADDA.L  #1,A0
        LEA     ModRegD,A1
PRNTR24 CMP.B   #0,(A1)
        BEQ     PRNTR25
        MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR24
PRNTR25 LEA     PRNTBUF,A1
        MOVE.L  #13,D0
        TRAP    #15
        RTS

PRINTR3 MOVE.L  #0,TmpNum
        LEA     OpCode,A1
PRNTR30 ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR30
PRNTR39 LEA     OpCode,A1
        MOVE.L  CurrAdd,D7
        MOVE.L  D7,TmpNum
        LEA     PRNTBUF,A6
        JSR     HEXTURN
        MOVE.L  #0,TmpNum
        LEA     PRNTBUF,A0
        ADDA.L  #10,A0
PRNTR31 MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        ADDI.L  #1,TmpNum
        CMP.L   #8,TmpNum
        BNE     PRNTR31
        LEA     ModRegS,A1
PRNTR32 CMP.B   #0,(A1)
        BEQ     PRNTR33
        MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR32
PRNTR33 MOVE.B  #',',(A0)
        ADDA.L  #1,A0
        LEA     MovemBf,A1
PRNTR34 CMP.B   #0,(A1)
        BEQ     PRNTR35
        MOVE.B  (A1),(A0)
        ADDA.L  #1,A0
        ADDA.L  #1,A1
        CMP.B   #' ',(A1)
        BNE     PRNTR34
PRNTR35 LEA     PRNTBUF,A1
        MOVE.L  #13,D0
        TRAP    #15
        RTS

***ERRORPT: Prints error message
ERRORPT MOVE.L  CurrAdd,D7
        LEA     PRNTBUF,A6
        MOVE.L  D7,TmpNum
        JSR     HEXTURN
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'D',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'T',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'A',(A6)
        ADDA.L  #1,A6
        MOVE.B  #' ',(A6)
        ADDA.L  #1,A6
        MOVE.B  #'$',(A6)
        ADDA.L  #1,A6
        MOVE.W  C16Bt1,D7
        MOVE.L  D7,TmpNum
        JSR     HexTurn4
        LEA     PRNTBUF,A1
        MOVE.B  #13,D0
        TRAP    #15
        RTS
        

CurrAdd DS.L    $1
OneAdd  DS.L    $1
EndAdd  DS.L    $1
C16Bt1  DS.W    $1
C16Bt2  DS.W    $1
C16Bt3  DS.W    $1
C16Bt4  DS.W    $1
C16Bt5  DS.W    $1
MdRgNum DS.B    $1
MdRgVal DS.B    $1
ExtraBt DS.B    $1
TempBt  DS.B    $1
OpReg   DS.B    $1
OpMode  DS.B    $1
TmpNum  DS.L    $1
ImDat   DS.W    $1
PRNTBUF DC.B    '                                                                                ',0
OpCode  DC.B    '        ',0
OpSize  DS.B    $1
TmpCool DC.B    '          ',0
ModRegS DC.B    '          ',0
ModRegD DC.B    '          ',0
TempLoc DC.B    '          ',0
Comma   DC.B    ',',0
MovemBf DC.B    '                                                ',0
Imm     DC.B    '#',0
Hex     DC.B    '$',0
EndStr  DC.B    0
LabelNm DS.B    $1
ErrorMg DC.B    ' DATA ',0
EntStrt DC.B    'Please enter the starting address (Hex, capital, 6 characters, nothing else)',0
EntEnd  DC.B    'Please enter the ending address (Hex, capital, 6 characters, nothing else)',0
EntInv  DC.B    'Invalid address!',0
EntNR   DC.B    'Type y or n, please!',0
DoMore  DC.B    'Would you like to decode another address? (y for yes, n for no)',0
Goodbye DC.B    'Goodbye!',0
InputBf DC.B    '                                                                                ',0
IndNum  DS.B    $1
Cont    DC.B    'Press enter to continue..',0
TmpNum2 DC.L    $1

splash_TEXT_CHROMA_TITLE
        DC.B    '  _______                    ______   _______  _     _',CR,LF
	    DC.B    ' (___ ___)                  |        |       | |   _',CR,LF
	    DC.B    '    | |  ____  ____ ____    |        |       | |  _',CR,LF
	    DC.B    '    | | / _  )/ _  |    \   |------| |-------| |- _',CR,LF
	    DC.B    '    | |( (/ /( ( | | | | |  |      | |       | |   _',CR,LF
	    DC.B    '    |_| \____)\_||_|_|_|_|  |______| |_______| |    _',CR,LF,CR,LF
	    DC.B    '   _____   _                                  _     _',CR,LF
	    DC.B    '  (____ \ (_)                                | |   | |',CR,LF
	    DC.B    '   _   \ \ _  ___  ____  ___  ___  ____ ____ | | _ | | ____  ____',CR,LF
	    DC.B    '  | |   | | |/___)/ _  |/___)/___)/ _  )    \| || \| |/ _  )/ ___)',CR,LF
	    DC.B    '  | |__/ /| |___ ( ( | |___ |___ ( (/ /| | | | |_) ) ( (/ /| |',CR,LF
	    DC.B    '  |_____/ |_(___/ \_||_(___/(___/ \____)_|_|_|____/|_|\____)_|',CR,LF,CR,LF
        DC.B    '--------------------------------------------------------------------------------',CR,LF,0

        END     START


*~Font name~Courier~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
