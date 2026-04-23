       IDENTIFICATION DIVISION.

       PROGRAM-ID. CALC2000.
      *   Programmers.: Kirby Dunker, Jason Casillas, Violet French
      *   Date........: 2026.01.29
      *   Github URL..:
      *   https://github.com/Pirategirl9000/CALC2000
      *   Description: This program uses hard coded values to calculate
      *   investments and doubles them twice.

       ENVIRONMENT DIVISION.

       INPUT-OUTPUT SECTION.

       DATA DIVISION.

       FILE SECTION.

       WORKING-STORAGE SECTION.

       01  INPUT-VALUES.

           05  INVESTMENT-AMOUNT           PIC 99999        VALUE 1000.
           05  NUMBER-OF-YEARS             PIC 999          VALUE 10.
           05  YEARLY-INTEREST-RATE        PIC 9V9          VALUE 5.5.

       01  WORK-FIELDS.
           05  FUTURE-VALUE                pic 9(7)v99.
           05  YEAR-COUNTER                pic 999.
           05  EDITED-WHOLE-VALUE          PIC ZZ,ZZZ,ZZ9.
           05  EDITED-DECIMAL-VALUE        PIC ZZZ,ZZZ.99.

       PROCEDURE DIVISION.

       000-CALCULATE-FUTURE-VALUES.
           Display "Calculating Future Values".
           PERFORM 100-CALCULATE-FUTURE-VALUE.
           COMPUTE INVESTMENT-AMOUNT = INVESTMENT-AMOUNT * 2.
           PERFORM 100-CALCULATE-FUTURE-VALUE.
           COMPUTE INVESTMENT-AMOUNT = INVESTMENT-AMOUNT * 2.
           PERFORM 100-CALCULATE-FUTURE-VALUE.
           DISPLAY "END OF SESSION".
           STOP RUN.

       100-CALCULATE-FUTURE-VALUE.
           MOVE INVESTMENT-AMOUNT TO FUTURE-VALUE.
           MOVE 1 TO YEAR-COUNTER.
           PERFORM 120-CALCULATE-NEXT-FV
               UNTIL YEAR-COUNTER > NUMBER-OF-YEARS.
           PERFORM 140-DISPLAY-VALUES.

       120-CALCULATE-NEXT-FV.
           COMPUTE FUTURE-VALUE ROUNDED =
                FUTURE-VALUE +
                (FUTURE-VALUE * YEARLY-INTEREST-RATE / 100).
           ADD 1 TO YEAR-COUNTER.

        140-DISPLAY-VALUES.
            DISPLAY "------------------------".
            MOVE INVESTMENT-AMOUNT TO EDITED-WHOLE-VALUE.
            DISPLAY "Investment Amount = " EDITED-WHOLE-VALUE.
            MOVE NUMBER-OF-YEARS TO EDITED-WHOLE-VALUE.
            DISPLAY "Numer of Years    = " EDITED-WHOLE-VALUE.
            MOVE YEARLY-INTEREST-RATE TO EDITED-DECIMAL-VALUE.
            DISPLAY "Yearly Interest   = "    EDITED-DECIMAL-VALUE.
            MOVE FUTURE-VALUE TO EDITED-DECIMAL-VALUE.
            DISPLAY "Future Value      = " EDITED-DECIMAL-VALUE.
