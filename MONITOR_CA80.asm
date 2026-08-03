
  ;TITLE CA80 MONITOR V3.0
;SUBTTL MIK08 Copyright (C)1987 Stanislaw Gardynik 05-590 Raszyn
PA:        EQU       0F0H  ; 8255 - klawiatura i wyswietlacz
PB:        EQU       0F1H
PC:        EQU       0F2H
CONTR:     EQU       0F3H ;KONF/90 - slowo sterujace ;PA - wejscie,   PB,PC - wyjscie
KONF:      EQU       90H
;PA1:       EQU       0E8H
;PB1:       EQU       0E9H
;PC1:       EQU       0EAH
;CONTR1:    EQU       0EBH
KONF1:     EQU       0B4H   
  ;Adresy kanalow zegara typu Z80A CTC ;Strob CTF8 - zobacz schemat ideowy (rys R8)
CHAN0:     EQU       0F8H      ;Kanal 0
CHAN1:     EQU       0F9H      ;Kanal 1
CHAN2:     EQU       0FAH      ;Kanal 2
CHAN3:     EQU       0FBH      ;Kanal 3
;CCR0 - slowo sterujace dla kanalu 0  ;TC0  - stala dla timera
CCR0:      EQU       87H       ;Tryb timer
TC0:       EQU       10        ;Stala dla timera
ZCHAN:     EQU       3         ;Stala zerujaca kanal 
CCR1:      EQU       7         ;Tryb timer
TC1:       EQU       250       ;Stala dla timera 
RESI:      EQU       0FCH      ;Kasowanie INT
SYGNAL:    EQU       0ECH      ;Sygnal dzwiekowy
HLUZYT:    EQU       0C100H    ;HL- uzytkownika
PCUZYT:    EQU       0C000H    ;PC- uzytkownika
WMSEK:     EQU       5         ;Wzorzec WMSEK
GKLAW:     EQU       10H       ;Kod tab. klaw. "G"
SPAC:      EQU       11H       ;Kod tab. klaw. "."
CR:        EQU       12H       ;Kod tab. klaw. "="
MKLA:      EQU       58H       ;Kod rzecz. klaw. "M"
MKLA30:    EQU       MKLA AND 0FH  ;Bity B3-B0
MKLA64:    EQU       MKLA AND 70H  ;Bity B6-B4
KRP:       EQU       0F4D3H    ;Kod rozkazu OUT (0F4H),A
RST30:     EQU       0F7H      ;Kod rozkaz. RST 30H
;Stale sterujace pojedyncza cyfra wyswietlacza
; - dla procedury COM
GLIT:      EQU       3DH       ;Kod siedmioseg. litery G
ZGAS:      EQU       0         ;Zgaszenie cyfry wyswiet.
KRESKA:    EQU       40H       ;Zaswiec. srodkow. segment.
ANUL:      EQU       8         ;Zaswiec. dolnego segmentu
ROWN:      EQU       48H       ;Znak rownosci
KROP:      EQU       7         ;Zaswiecenie kropki
;===
LICZP:  EQU 0FE08h  ;Licznik przerwan
TCA0:   EQU 0FE0Ah  ;Stala dla LICZ0
TC1_8:  EQU 0FE0Bh  ;Stala dla LICZ1
BUF:    EQU 0FE0Ch  ;Bufor na 8 cyfr
      ;Obszar zmiennych programu Kalkulatora  Zlecenie *82
BUFX:  EQU 0FE10h 
BUFY:  EQU 0FE1Ah
BUFX1: EQU 0FE24h ; Bufor pomocniczy
BUFY1: EQU 0FE2Eh ;Bufor pomocniczy
STAT:  EQU 0FE38h ;Rodzaj operacji
STAT1: EQU 0FE39h ;Komorka pomocnicza
    ;* Obszar zmiennych programu CA88 MONITOR *
    ;Obszar zmiennych zegara. Obsluga w NMI. ;Obsluga jak na str.149 w MIK05
SLCI:  EQU 0FE3Ah  ;Liczenie do tylu
STIME: EQU 0FE3Bh  ;Licznik MODUL256
SMSEK: EQU 0FE3Ch  ;MiliSEK
SSET:  EQU 0FE3Dh  ;Setne SEK
SSEK:  EQU 0FE3Eh  ;SEKundy
SMIN:  EQU 0FE3Fh  ;Minuty
SGODZ: EQU 0FE40h
    ;Obsluga czasow dla powiekszalnika. ;Obsluga w NMI. Liczenie do tylu.
SETPOW: EQU 0FE41h  ;setneSEK
SEKPOW: EQU 0FE42h  ;SEKundy
    ;Timer i notatnik. TIMER obslugiwany w NMI.
TIMUZ:  EQU 0FE44h  ;UZ-timera
TIMERX: EQU 0FE45h  ;0-99min TIMER
NOTATX: EQU 0FE46h  ;MIES/DNI NOTAT.
     ;Obszar zmiennych dla pozytywki
TGRAZ:  EQU 0FE48h  ;Dla test.pozyt.
POTENC: EQU 0FE4Bh  ;Wartosc potecj.
TEMPO:  EQU 0FE4Ch  ;Tempo melodii
TEMPOS: EQU 0FE4Dh  ;Tempo swiatel
STBUD:  EQU 0FE4Eh  ;Zobacz etykiet. Z3:
LNUT:   EQU 0FE4Fh  ;Wskaz. wygryw. nuty
PLNUT:  EQU 0FE51h  ;Pamiec pierwsz.nuty
ILPOW:  EQU 0FE53h  ;Ilosc powtorzen
LGRA:   EQU 0FE55h  ;Wskaz. nr. melodii
LICZ_8: EQU 0FE57h  ;Dlug. rzeczyw. nuty
DRZEM1: EQU 0FE58h  ;Drzemka 1
TBUDX1: EQU 0FE59h  ;Czas budzika 1
DRZEM2: EQU 0FE5Bh  ;Drzemka 2
TBUDX2: EQU 0FE5Ch  ;Czas budzika 2
TGRAX:  EQU 0FE5Eh  ;Adr. tabl. GRANIA
TMELX:  EQU 0FE60h  ;Adr. tabl. MELODII
       ;Obszar zmiennych programu swiatel
LICZS:  EQU 0FE62h  ;Licznik biezacy
ADRSW:  EQU 0FE63h  ;Aktual.adr.swiat.
DLSW:   EQU 0FE65h  ;Aktual.dlugosc
ADRSWX: EQU 0FE67h  ;Pamiec adr.poczat.
DLSWX:  EQU 0FE69h  ;Pamiec dlugosci
       ;Obszar zmiennych tablicy zal/wyl
TZALX:  EQU 0FE6Bh  ;Tabl. zal/wyl 
TZAL:   EQU 0FE80h
      ;Obszar <FFC1,FFCC> jest inicjowany wraz z wcisnieciem klawisza "M".
TOS:   EQU 0FF8Dh                                                    ;Dno stosu systemowego
MTOP:  EQU       TOS/256        ;Starszy bajt TOS
      ;Obszar przechowywania rejestrow uzytkownika w czasie gdy wykonywany jest program monitora.
ELOC:  EQU 0FF8Dh ;E
DLOC:  EQU 0FF8Eh ;D
CLOC:  EQU 0FF8Fh ;C
BLOC:  EQU 0FF90h ;B
FLOC:  EQU 0FF91h ;F
ALOC:  EQU 0FF92h ;A
IXLOC: EQU 0FF94h ;Wskaz. starszy bajt IX 0FF95h
IYLOC: EQU 0FF96h ;Wskaz. starszy bajt IY 0FF97h      
SLOC:  EQU 0FF98H ;Wskaz.starszy bajt SP 0FF99h
    ;EXIT - procedura wejscia do programu uzytkow.
    ;WEJ: SP=TOS - rej. SP musi wskazywac TOS !
    ;WYJ: odtworzenie rejestrow uzytkownika a nastepnie skok do programu uzytkownika.
    ;(rozkaz JP PCUZYT)
EXIT:  EQU 0FF99h 
 KROK: EQU 0FFA2h     
 LLOC: EQU 0FFA5h  ;L
 HLOC: EQU 0FFA6h  ;Rej. H uzytkownika
 PLOC: EQU 0FFAAh  ;Wsk. starszy bajt PC
 TLOC: EQU 0FFABh  ;Pulapka1
 DLUG:  EQU 0FFB1h ;Dlug. bloku danych = 10h
 MAGSP: EQU 0FFB2h ;Szybkosc transmisji 25h
      ;Klucze programowe
      ;GSTAT=0 - wykonywany program uzytkownika
      ;GSTAT#0 - wykonywany program monitora
      ;ZESTAT=0 - maskowanie obslugi zegara w NMI
      ;ZESTAT#0 - zegar obslugiwany 
 GSTAT:  EQU 0FFB3h ;FF
 ZESTAT: EQU 0FFB4h ;FF
         ;Skoki posrednie
         ;M8 - obsluga zlecenia zdefiniowanego przez uzytkownika (klawisz "8")
         ;ERRMAG - obsluga blednego odczytu rekordu z magnetofonu.
         ;EM - emulator
         ;RTS - po wlaczeniu zasilania nastepuje skok
         ;do RTS/803 JESLI PA1=1 (uklad U7/8255)
 M8:     EQU 0FFB5h ;C30008  JP        800H           ;Zobacz pkt 1.11 (MIK05)
 ERRMAG: EQU 0FFB8h ;C38704  JP        ERROR2
 EM:     EQU 0FFBBh ;C30608  JP        806H
 RTS:    EQU 0FFBEh ;C30308  JP        803H
        ;Systemowe skoki posrednie - inicjowane wraz z wcisnieciem klawisza "M".
        ;APWYS - wskazuje polozenie parametru wyswietlacza PWYS.
        ;CSTS - procedura systemowa
        ;CI   - procedura systemowa
        ;AREST - skok do procedury RESTAR wykonywanej po napotkaniu 
        ;rozkazu RST 30H/F7 w programie uzytkownika - prawidlowe przejscie z progra-
        ;mu uzytkownika do programu monitora.
 APWYS: EQU 0FFC1h ;PWYS  F6FF                
 CSTS:  EQU 0FFC3h ;C33001 JP CSTSM          ;Procedura systemowa
 CI:    EQU 0FFC6h ;C38401 JP CIM            ;Procedura systemowa
 AREST: EQU 0FFC9h ;C34605 JP RESTAR
 NMIU:  EQU 0FFCCh ;C9 RET                      ;Proced. NMI uzytkow.
 INTU:  EQU 0FFCFh ;C38704 JP ERROR2 - Skok do obslugi bledu
        ;Ponizsze komorki nie sa inicjowane po wlaczeniu zasilania
 INTU0:  EQU 0FFD0H 
 INTU1:  EQU 0FFD2h 
 INTU2:  EQU 0FFD4h 
 INTU3:  EQU 0FFD6h 
 INTU4:  EQU 0FFD8h 
 INTU5:  EQU 0FFDAh
 INTU6:  EQU 0FFDCh
 INTU7:  EQU 0FFDEh 
       ;Liczniki programowe
       ;LCI,SYG - liczniki dla potrzeb procedury CI - obslugiwane w NMI.
       ;TIME - licznik binarny modulo256 (licz. do tylu) zmniejszany co 2 mS
       ; w procedurze NMI /przeznaczony dla potrzeb uzytkownika.
 LCI:  EQU 0FFE8h  ;licznik klawiat.
 SYG:  EQU 0FFE9h  ;Sygnal wcis. klaw.
 TIME: EQU 0FFEAh  ;Licznik modulo256
         ;Zegar czasu rzeczywistego odliczanie czasu w kodzie BCD
 MSEK:   EQU 0FFEBh ;<0,4>
 SETSEK: EQU 0FFECh ;<0,99> setne sek.
 SEK:    EQU 0FFEDh ;<0,59> sekundy
 MIN:    EQU 0FFEEh ;<0,59> minuty
 GODZ:   EQU 0FFEFh ;;<0,23> godziny
 DNITYG: EQU 0FFF0h ;<7,6,5,4,3,2,1>    ;Dni tygodnia - odliczanie do tylu !!
 DNIM:   EQU 0FFF1h ;<1...>dni miesiaca
 MIES:   EQU 0FFF2h ;<1,12> miesiace
 LATA:   EQU 0FFF3h ;;<0,99> rok
      ;KLAW - aktualny stan portu wyjsciowego PA/F0
            ; plytce MIK94. Wykorzystuja procedury CSTS oraz NMI.
            ;SBUF - bity B7,B6,B5 wskazuja aktualnie wyswietlana cyfre
            ; z bufora BWYS. Wykorzystuje wylacznie procedura NMI.
 KLAW:  EQU 0FFF4h 
 SBUF:  EQU 0FFF5h 
 PWYS:  EQU 0FFF6h ; Parametr wyswietlacza
 BWYS:  EQU 0FFF7H                         
 CYF0:  EQU 0FFF7h ;Cyfra nr 0
 CYF1:  EQU 0FFF8h ;Cyfra nr 1
 CYF2:  EQU 0FFF9h ;Cyfra nr 2
 CYF3:  EQU 0FFFAh ;Cyfra nr 3
 CYF4:  EQU 0FFFBh ;Cyfra nr 4
 CYF5:  EQU 0FFFCh ;Cyfra nr 5
 CYF6:  EQU 0FFFDh ;Cyfra nr 6
 CYF7:  EQU 0FFFEh ;Cyfra nr 7
;==
          ORG       0000H
;****** P R O G R A M   G L O W N Y *********
CA80:
       nop 
       nop 
       nop
       nop
       jp CA80N 
TI:
          RST       USPWYS    ;Ustawienie PWYS
TI1:
          PUSH      BC        ;Ochrona BC
          CALL      CI        ;Pobranie znaku
          PUSH      AF        ;Ochrona AF
          LD        C,A
          JR        TI1cd     ;Ciag dalszy 
CLR:
          RST       USPWYS    ;Ustawienie PWYS
CLR1:
          PUSH      BC
          LD        C,ZGAS    ;Wygaszenie cyfry
          LD        B,8       ;Max. ilosc cyfr do wygasz
          JR        CLR2      ;Ciag dalszy
;LBYTE - procedura systemowa 
LBYTE:
          LD        C,A       ;Ochrona A
          RST       USPWYS    ;Ustawienie PWYS
          LD        A,C       ;Odtworzenie A
LBYTE1:
          PUSH      HL
          PUSH      DE        ;Ochrona HL i DE
          JP        LBYTcd    ;Ciag dalszy 
;LADR - procedura systemowa wysw. HL
LADR:
          RST       USPWYS    ;Ustawienie PWYS
LADR1:
          LD        A,L
          CALL      LBYTE1    ;Wysw. mlodszego bajtu
          LD        A,H
          JR        LADRcd    ;Ciag dalszy
;USPWYS - procedura pomocnicza
USPWYS:
          PUSH      HL
          PUSH      DE        ;Ochrona HL,DE
          LD        HL,6
          ADD       HL,SP     ;HL- wskazuje PCU
          JR        USPWcd    ;Ciag dalszy
RESTA:
          DI                  ;Maskowanie przerwan
          JP        AREST     ;Skok do RESTAR
KO2:
          defb        79H,50H,50H,0FFH ;Komunikat "Err"
          JP        INTU      ;Obsluga przerwania INT
TI1cd:
          CALL      CO1       ;Wysw. cyfry szesnastkow.
          POP       AF        ;Odtworzenie AF
          POP       BC        ;Odtworzenie BC
          RET
;Dokonczenie procedury CLR
CLR2:
          CALL      COM1      ;Wygaszenie cyfry
          DJNZ      CLR2
          POP       BC        ;Odtworzenie BC
          RET
;Dokonczenie procedury LADR
LADRcd:
          PUSH      HL        ;Ochrona HL
          LD        HL,(APWYS)          ;HL- adres PWYS
;Ustawienie PWYS30 dla potrzeb starszego bajtu
          INC       (HL)
          INC       (HL)
          CALL      LBYTE1    ;Wysw. starszego bajtu
;Odtworzenie PWYS30
          DEC       (HL)
          DEC       (HL)
          POP       HL        ;Odtworzenie HL
          RET
;Dokonczenie procedury PWYS
;
USPWcd:
;Pobranie PCU do rejestrow DE
          LD        E,(HL)    ;Mlodszy bajt PCU
          INC       HL
          LD        D,(HL)    ;Starszy bajt PCU
          LD        A,(DE)    ;Pobranie (PCU)
          INC       DE        ;Zwiekszenie adresu PCU
;Odtworzenie PCU
          LD        (HL),D    ;Starszy bajt
          DEC       HL
          LD        (HL),E    ;Mlodszy bajt
          LD        HL,(APWYS) ;Pobranie adresu PWYS
          LD        (HL),A    ;(PWYS):=(PCU)
          POP       DE
          POP       HL        ;Odtworzenie HL,DE
          RET
          defb        85H       ;Rok powstania 1985
SPEC:
          RET
NMI:
          PUSH      AF
          PUSH      HL
          PUSH      DE
          PUSH      BC        ;Ochrona AF,HL,DE,BC
;.COMMENT%
;Obsluga klawiatury - generowanie sygnalu wcisniecia klawisza.
;Liczniki LCI i SYG wspolpracuja z procedura CI.
          LD        HL,LCI    ;Adres licznika klawiat.
          XOR       A         ;Zerowanie A
          CP        (HL)      ;Czy LCI=0
          JR        Z,KCI
          DEC       (HL)      ;Zmniejsz. licznika LCI
KCI:      INC       HL        ;Wskazuje licznik SYG
          CP        (HL)      ;Czy SYG=0?
          JR        Z,KSYG    ;Rowny zeru
          DEC       (HL)      ;Zmniejsz. licznika SYG
          OUT       (SYGNAL),A ;Generowanie impulsu
KSYG:     INC       HL        ;Wskazuje licznik TIME
          DEC       (HL)      ;Zmniejsz. licznika TIME
          LD        A,(ZESTAT)
          OR        A         ;Czy ZESTAT=0 ?
          JR        Z,ZKON1   ;Zegar wylaczony
;Obsluga zegara czasu rzeczywistego
          INC       HL        ;Wskazuje MSEK
          LD        DE,TABC   ;Adres tablicy TABC
          LD        B,LTABC   ;Ilosc elementow w TABC
PZEG:
          EX        DE,HL
          LD        A,(DE)    ;Pobranie czasu
          INC       A         ;Zwiekszenie
          DAA                 ;W kodzie BCD
          CP        (HL)      ;Porownanie z ograniczeniem
          EX        DE,HL     ;HL - wskazuje czas
          JR        NZ,ZKON
          XOR       A         ;Zerowanie A i CY
;CY=0 - wazne dla rozkazu DAA
          LD        (HL),A
          INC       DE
          INC       HL
          DJNZ      PZEG
                              ;DE - wskazuje TABM
          DEC       (HL)      ;Zmniejsz. dni tygodnia
          JR        NZ,PZEG1
          LD        (HL),7    ;Dnityg <7,6,5..1>
PZEG1:
          INC       HL        ;Wskaz. dni miesiaca
          INC       HL        ;Wskazuje MIES
          LD        A,(HL)    ;Pobranie mies
;Miesiace odliczane sa w kodzie BCD <1,12>
;Zamiana kodu BCD na binarny
          CP        0AH
          JR        C,OKM     ;Gdy MIES=<9
          SUB       6         ;Gdy MIES>9
;Wyliczanie adresu w TABM
;TABM musi lezec w obrebie strony
OKM:
          DEC       A
          ADD       A,E
          LD        E,A       ;TABM musi byc na stronie
          LD        A,(DE)    ;Pobranie ograniczenia
          LD        D,A
          DEC       HL
          LD        A,(HL)    ;Pobr. dni miesiaca
          INC       A
          DAA
          CP        D         ;Porownanie z ogranicz.
          JR        C,ZKON
          LD        A,1
          LD        (HL),A    ;Inicjacja dni mies.
          INC       HL
          LD        A,(HL)    ;Pobranie miesiecy
          INC       A
          DAA
          CP        13H
          JR        C,ZKON
          LD        A,1
          LD        (HL),A    ;Inicjacja miesiecy
          INC       HL
          LD        A,(HL)    ;Lata
          INC       A
          DAA
ZKON:     LD        (HL),A
ZKON1:
          LD        HL,SBUF   ;MIK94
          LD        A,(HL)
          ADD       A,20H     ;Zwiekszenie licznika
          LD        (HL),A
          INC       HL
          INC       HL        ;Wskazuje BWYS
          AND       0E0H      ;Wyciecie bitow licznika
          LD        B,A       ;Przechowanie stanu licz
          LD        A,0FFH
          OUT       (PB),A    ;Wygaszenie wyswietl.
          IN        A,(PC)
          AND       1FH       ;Zerow. starego licznika
          OR        B         ;Ustaw. nowej wartoscI
          LD        C,A       ;Nowa wart. portu PC
          OUT       (PC),A    ;Wybranie kolejnej cyfry
          LD        A,B       ;Stan licz. modulo 8
          RLCA
          RLCA
          RLCA                ;Licznik na bitach B2-B0
          ADD       A,L       ;Wylicz. adresu w BWYS
          LD        L,A       ;BWYS w obrebie strony !
          LD        A,(HL)    ;Pobranie znaku do wysw.
          CPL
          OUT       (PB),A    ;Wysw. znaku
ZMNMI:  LD      A,C     ;Aktualny stan portu PC
        OR      0FH     ;Wymuszenie 1 na PC3-PC0
        AND     0FEH    ;Wymuszenie 0 na PC0
        OUT     (PC),A  ;Ustawienie PC dla M
        IN      A,(PA)  ;Odczyt matrycy klawiat.
        RRCA            ;PA6-PA1 na A5-A0
        AND     03FH    ;Zerowanie A7-A6
        CP      3EH     ;Czy klawisz 'M'
        LD      A,C     ;Aktualny stan PC
        OUT     (PC),A  ;Odtworzenie PC
        JP      Z,MWCIS ;Wcisniety klaw. 'M'
        POP     BC      ;Odtworzenie BC
        CALL    NMIU    ;Obsluga NMI uzytkownika
        POP     DE
        POP     HL
        POP     AF
        RETN
        defb      -1,-1,-1,-1 ; FF FF FF FF
        defb      -1,-1,-1,-1
        defb      -1,-1,-1,-1
;Dokonczenie procedury LBYTE
LBYTcd:
          LD        E,A       ;Ochrona A
          LD        HL,(APWYS) ;Adres PWYS
          LD        A,(HL)    ;Pobranie PWYS
          LD        D,A       ;Ochrona PWYS
          AND       0FH
          ADD       A,10H     ;PWYS74=1
          LD        (HL),A    ;Wysw. bez przesuwania
          LD        A,E
          AND       0FH       ;Mlodsza cyfra
          LD        C,A
          CALL      CO1       ;Wysw. mlodszej cyfry
          LD        A,E
          RRCA
          RRCA
          RRCA
          RRCA
          AND       0FH       ;Starsza cyfra
          LD        C,A
          INC       (HL)      ;PWYS-nast. pozycja
          CALL      CO1       ;Wysw. starszej cyfry
          LD        (HL),D    ;Odtworzenie PWYS
          LD        A,E       ;Odtworzenie A
          POP       DE
          POP       HL        ;Odtworzenie HL i DE
          RET
;JP   CSTSM -inicjowane po wlaczeniu zasil.
CSTSM:
        PUSH    HL
        PUSH    BC
        LD      L,4     ;L-licznik
CST1:
        DEC     L       ;L=3,2,1,0,0FFH
        JP      M,CST2  ;Klaw. nie wcisniety
        LD      A,L     ;A=3,2,1,0
;Sterowanie bitami PC3-PC0 gdyz PC7-PC5
;nie moga ulec zmianie.
;PC75 - ustawiane w przerwaniu NMI!
        RLCA          ;A0=0, A2-A1 nr linii w PC
        OUT     (CONTR),A ;Zerowanie linii w PC
        IN      A,(PA)  ;Odczyt matrycy klawiat.
        RRCA            ;Wazne PA6-PA1 na A5-A0
        AND     3FH     ;Tylko PA6-PA1
        LD      H,A     ;Ochrona A
        LD      A,L     ;Aktualny nr. bitu
        RLCA            ;A2-A1 nr. bitu
        INC     A       ;A0=1
        OUT     (CONTR),A ;Przywrocenie 1
        LD      A,H     ;Aktualny stan PA6-PA1
        CP      3FH     ;Czy klawisz wcisniety ?
        JR      Z,CST1  ;A=3FH,CY=0 nie wcisniety
;Klawisz wcisniety H#3FH !
        LD      A,L     ;nr. bitu
        RRCA
        RRCA            ;Bity A1-A0 na A7-A6
        OR      H       ;Suma logiczna z H
        POP     BC      ;A-kod rzeczywisty klaw.
        POP     HL      ;Odtworzenie BC,HL
        JR      KONW    ;str.10 w MIK08
        defb      -1,-1
;Wlasciwy poczatek programu glownego
CA80N:  LD      A,KONF  ;Ustawienie konfigur.
        OUT     (CONTR),A ;PA-wejscie, PB,PC- wyj.
        JP      CA80A   ;Ciag dalszy

KONW:   PUSH    HL
        PUSH    BC      ;Ochrona HL i BC
        LD      HL,TKLAW ;Adres tablicy TKLAW
        LD      B,LTKLAW ;Dlugosc tablicy
CST5:
        CP      (HL)    ;Czy to ten ?
        SCF             ;CY=1
        JR      Z,CST2  ;Znaleziono !
        INC     HL      ;Na nastepny kod rzeczyw.
        DJNZ    CST5    ;Szukaj dalej
        OR      A       ;Klawisz nielegalny (CY=0)
CST2:   LD      A,L     ;Pobranie kodu tablicowego
        POP     BC
        POP     HL      ;Odtw. HL i BC
        RET
;**********************************************
;.COMMENT%
;MA - zlecenie *A
;Obliczanie sumy roznicy dwoch czterocyfrowych liczb szesnastkowych.
;*A[LICZBA1][SPAC][LICZBA2][CR]
MA:       CALL      EXPR      ;Pobranie parametrow
          defb        40H
          POP       DE        ;LICZBA2
          POP       HL        ;LICZBA1
          PUSH      HL
          ADD       HL,DE     ;LICZBA1 + LICZBA2
          CALL      LADR      ;Wyswietlenie sumy
          defb       44H
          POP       HL
          OR        A         ;CY=0
          SBC       HL,DE     ;LICZBA1 - LICZBA2
          CALL      LADR      ;Wyswietlenie roznicy
          defb        40H

CIM:
          PUSH      HL        ;Ochrona HL
          LD        HL,LCI    ;Licznik zmniej. w NMI
CI0:      LD        (HL),20   ;20*2=40 mS
CI1:      LD        A,(HL)
          OR        A
          JR        NZ,CI1    ;Opoznienie 40 mS
          CALL      CSTS      ;Czy klaw. wcisniety ?
          JR        C,CI0     ;Czekaj na puszczenie
;Klawisz puszczony
CI2:
          LD        (HL),20   ;40 mS
CI3:      LD        A,(HL)
          OR        A
          JR        NZ,CI3    ;Czekaj 40mS
          CALL      CSTS      ;Czy klawisz wcisniety ?
          JR        NC,CI2    ;Czekaj na wcisniecie
;Klawisz wcisniety
          INC       HL        ;Wskazuje licznik SYG
          LD        (HL),50   ;50*2=100mS
;Sygnal dzwiekowy generow. jest przez 100 mS
;Realizuje przerwanie NMI
          POP       HL        ;Odtworzenie HL

CRSPAC:
          CP        SPAC
          RET       Z         ;Z=1 i CY=0 - SPAC
          CP        CR
          SCF
          RET       Z         ;CY=1 - znak CR
          CCF
          RET                 ;Z=0 - inny niz CR,SPAC

COM:
          RST       USPWYS    ;ustawienie PWYS
COM1:
          PUSH      HL
          PUSH      BC        ;Ochrona HL i BC
          LD        HL,(APWYS) ;Adres PWYS
          LD        C,(HL)    ;Pobranie PWYS
          LD        A,C
          RRCA
          RRCA
          RRCA
          RRCA
          AND       0FH       ;Ilosc znakow angazow.
          LD        B,A
          JR        Z,CO2     ;0 znakow angazowanych
          LD        A,C
          AND       0FH       ;Nr. pozycji wyswiet.
          ADD       A,B
          CP        9
          JR        NC,CO2    ;Nielegalne PWYS
          ADD       A,L
          LD        L,A
;HL - adres najstarszej angazowanej cyfry
;Bufor BWYS musi lezec w obrebie strony
COM2:
          DEC       B
          JR        Z,COM3    ;Wszyst. znaki przesun.
          DEC       HL
          LD        A,(HL)
          INC       HL
          LD        (HL),A    ;Przes. znaku w BWYS
          DEC       HL
          JR        COM2      ;Przes. nastepny znak
COM3:
          POP       BC
          LD        (HL),C    ;Wyswietlenie znaku
          POP       HL
          RET

PRINT:
          RST       USPWYS
PRINT1:
          LD        A,(HL)    ;Pobranie znaku
          CP        0FFH      ;Czy znak 0FFH ?
          RET       Z         ;Wroc gdy 0FFH
          LD        C,A
          CALL      COM1      ;Wyswietlenie znaku
          INC       HL        ;Nastepny znak
          JR        PRINT1

CO:
          RST       USPWYS    ;Ustawienie PWYS
CO1:
          PUSH      HL
          PUSH      BC        ;Ochrona HL i BC
          LD        HL,TSIED ;Adr. tablicy TSIED
          LD        A,C
          CP        10H
          JR        NC,CO2    ;Cyfra nielegalna
          ADD       A,L       ;TSIED- w obrebie strony !
          LD        L,A
          LD        C,(HL)    ;Pobranie kodu cyfry
          CALL      COM1      ;Wyswietlenie
CO2:      POP       BC
          POP       HL
          RET

PARAM:
          RST       USPWYS    ;Ustawienie PWYS
PARAM1:
          RST       TI1       ;Pobranie pierwsz. znaku
          JR        Z,PARAM1 ;Gdy CR lub SPAC

PARA1:
          LD        HL,0
PAR1:     PUSH      AF        ;Ochrona AF
          CP        10H       ;Czy cyfra szesnast. ?
          JR        NC,PAR2   ;Nie szesnastkowa
          POP       AF        ;Odtw. wskaznikow
          ADD       HL,HL
          ADD       HL,HL
          ADD       HL,HL
          ADD       HL,HL     ;Przes. w lewo o 4 bity
          OR        L         ;Dopisanie ostat. cyfry
          LD        L,A
PAR3:     RST       TI1       ;Pobr. nast. znaku
          JR        PAR1
PAR2:     POP       AF        ;Odtw. znaku i wskaznik.
          JR        NZ,PAR3   ;Inny niz CR lub SPAC
          PUSH      AF        ;Ochrona AF
          CALL      CLR1      ;Zgasz. angazowanych cyfr
          POP       AF        ;Odtworzenie AF
          RET

EXPR:
          RST       USPWYS    ;Ustawienie PWYS
EXPR1:
          CALL      PARAM1    ;Pobranie liczby
          EX        (SP),HL
;Liczbe nalezy schowac przed adresem powrotu
          PUSH      HL        ;Chow. adr. powrotu
          DEC       C
          JR        Z,EXP2    ;Koniec pobier. ciagu
          JR        NC,EXPR1 ;Pobierz nast. liczbe
;Obsluga bledu lokalnego
EXP1:
          PUSH      BC        ;Ochrona BC
          LD        C,ANUL    ;Znak anulowania
          CALL      COM1      ;Wysw. znaku anulow.
          POP       BC        ;Odtw. BC
;Kasowanie ostatnio pobranej liczby
          POP       HL        ;Adr. powrotu
          EX        (SP),HL   ;Kasowanie
          INC       C         ;Przywr. stanu rej. C
          JR        EXPR1     ;Probuj raz jeszcze
EXP2:     RET       C         ;Ostatni musi byc CR
          JR        EXP1      ;Wcisnieto SPAC

CZAS:
          LD        A,(HL)
          RST       LBYTE     ;SEK
          defb        20H
          INC       HL
          LD        A,(HL)
          RST       LBYTE     ;MIN
          defb        23H
          INC       HL
          LD        A,(HL)
          RST       LBYTE     ;GODZ
          defb        26H
          DEC       HL
          DEC       HL        ;Odtworzenie HL
          RET

HILO:
          INC       HL
          LD        A,E       ;DE-HL
          SUB       L
          LD        A,D
          SBC       A,H
          RET
; C. D. - P R O G R A M U  G L O W N E G O
;
CA80A:
          LD        SP,TOS    ;Ustaw. stosu systemow.
;Inicjacja obszaru RAM angazowanego przez program MONITORA. Tablica TRAM/5C8
          LD        HL,KTRAM
          LD        DE,INTU+2 ;Pkt. 5.0 MIK05
          LD        BC,LTRAM ;Dlugosc bloku
          LDDR
          LD        A,TOS/256 ;Starszy bajt TOS/FF8D
          LD        I,A       ;Inicjacja rej. I
          IM        1         ;Przerwania "TRYB 1"
;Inicjacja ukladu zegara Z80A CTC
;LOW INTU0 - mlodszy bajt adresu INTU0/FFD0
          LD        A,INTU0 AND 255 ;Wektor dla Z80A CTC
          OUT       (CHAN0),A ;Wpisanie wektora ;Ustawienie kanalu 1 ukladu Z80A CTC w tryb
;"TIMER". Czest. wyjsciowa ZC/TO1=1 kHz
          LD        A,CCR1    ;Slowo sterujace
          OUT       (CHAN1),A ;Wpisanie CCR1
          LD        A,TC1     ;Stala dla timera
          OUT       (CHAN1),A ;Wpisanie stalej TC1
;Jesli PA0=1 (8255) to skok do emulatora MSID
STARTN:   IM        2         ; przerwania w tryb 2
          IN        A,(PA)    ;Odczyt portu PA
          RRCA                ;CY:=PA0
          JP        C,RTS     ; SKOK DO EMULATORA
          JR START  
          defb -1,-1 ,-1,-1,
          defb -1
;START - oczekiwanie na wprow. nowego zlecenia
;      Wejscie glowne do programu MONITORA

START:
          LD        SP,TOS    ;Ust. stosu systemowego
          RST       CLR       ;Zerowanie wyswietlacza
          defb        80H       ;Wszystkie cyfry
START1:   LD        HL,KO1    ;Poczatek komunikatu
          CALL      PRINT     ;Wyswiet. CA80
          defb        40H
          CALL      EMUL      ;Sprawdz. czy emulat.
          CALL      TI        ;Pobranie zlecenia
          defb        17H       ;Najstarsza cyfra wysw.
          LD        E,A       ;Numer zlecenia
          CP        LCT       ;Czy zlec. legalne ?
          JP P,ERROR2         ;Nielegalne !
          CP        GKLAW     ;Czy zlec. G
          JR        NZ,INNE   ;Inne niz G
          LD        C,GLIT    ;Kod siedmioseg. G
          CALL      COM       ;Wyswietlenie "G"
          defb        17H       ;PWYS
INNE:     RST       CLR       ;Kasuj "rr" z kom. "Err"
          defb        70H
          LD        BC,START ;Adres powrotu
          PUSH      BC        ;Na stos
          LD        C,2       ;2 parametry dla EXPR
;Wyliczenie adresu pod ktorym przechowywany jest adres procedury obsl.zlecenie.
          LD        HL,CTBL   ;Tablica zlecen
          LD        D,0       ;E- nr. zlecenia !
          ADD       HL,DE
          ADD       HL,DE     ;HL=HL+2*DE
;Pobranie adresu procedury
          LD        E,(HL)
          INC       HL
          LD        D,(HL)
          EX        DE,HL
          JP        (HL)      ;Pseudo CALL do proced.
;Tablica zlecen
;M0 - zlecenie nr. 0 (klawisz nr.0) itd
CTBL:
          defw        M0        ;Wyswietlenie zegara
          defw        M1        ;Ustawienie czasu
          defw        M2        ;Ustawienie daty
          defw        M3        ;Wymiana rej. procesora
          defw        M4        ;Zapis na magnetofon
          defw        M5        ;Zapis rekordu EOF
          defw        M6        ;Odczyt z magnetofonu
          defw        M7        ;Parametry transmisji
                              ;Inicjacja CA80
          defw        M8        ;Zlecenie uzytkownika
          defw        M9        ;Poszuk. slowa 8-16 bit
          defw        MA        ;Suma i roznica hex.
          defw        MB        ;Przesun. obszaru PAM.
          defw        MC        ;Praca krokowa
          defw        MD        ;Przegladanie pamieci
          defw        ME        ;Wpisanie stalej
          defw        MF        ;Przegladanie rejestr.
          defw        MG        ;Skok do progr. uzytkow.
LCT:       EQU       ($-CTBL)/2
;         ***********************************
;         * Zlecenia programu MONITORA    *
;         ***********************************
;M0 - wyswietlenie zegara GODZ/MIN/SEK
M0: ;0:

          LD        HL,SEK    ;Wysw. czasu
          CALL      CZAS      ;GODZ/MIN/SEK
M01:      CALL      CSTS      ;Czy klawisz wcisnien.?
          JR        NC,M0     ;Nie wcisniety
          LD        HL,DNIM   ;Klawisz wcisniety
          CALL      CZAS      ;ROK/MIES/DZIEN
          JR        M01
M1:       INC       C         ;3 parametry
          CALL      EXPR      ;Pobranie parametrow
          defb        20H       ;PWYS
          LD        HL,SEK    ;Adres SEK
DATUST:   POP       BC
          LD        (HL),C    ;SEK
          INC       HL
          POP       BC
          LD        (HL),C    ;MIN
          POP       BC
          INC       HL
          LD        (HL),C    ;GODZ
          RET

M2:       LD        C,4       ;4 parametry
          CALL      EXPR      ;Pobranie parametrow
          defb        20H
          LD        HL,DNITYG
          POP       BC
          LD        (HL),C    ;DNI TYG.
          INC       HL
          JR        DATUST
;*********************************************
ZMD:      CALL      SU1       ;Zlecenie *D
          JR        MC1       ;c.d. zlecenia MC !!

TKLAW:
        defb      0FBH    ;0/0
        defb      0EFH    ;1/1
        defb      0FDH    ;2/2
        defb      0DFH    ;3/3
        defb      0BBH    ;4/4
        defb      0AFH    ;5/5
        defb      0BDH    ;6/6
        defb      09FH    ;7/7
        defb      07BH    ;8/8
        defb      06FH    ;9/9
        defb      07DH    ;A/0AH
        defb      05FH    ;B/0BH
        defb      03BH    ;C/0CH
        defb      02FH    ;D/0DH
        defb      03DH    ;E/0EH
        defb      01FH    ;F/0FH
        defb      07EH    ;G/10H
        defb      0BEH    ;SPAC/11H
        defb      0FEH    ;CR/12H
        defb      03EH    ;M/13H
        defb      0F7H    ;W=F4/14H
        defb      0B7H    ;X=F3/15H
        defb      077H    ;Y=F2/16H
        defb      037H    ;Z=F1/17H
LTKLAW:    EQU       $-TKLAW

TSIED:
          defb        3FH,6,5BH,4FH       ;0,1,2,3
          defb        66H,6DH,7DH,7       ;4,5,6,7
          defb        7FH,6FH,77H,7CH     ;8,9,A,B
          defb        39H,5EH,79H,71H     ;C,D,E,F

TABC:
          defb        WMSEK     ;Wzorzec milisekund
          defb        0         ;SETNE SEK
          defb        60H       ;Sekundy
          defb        60H       ;MIN
          defb        24H       ;GODZ
LTABC:     EQU       $-TABC
;TABM musi byc pod TABC !!!
TABM:
          defb        32H       ;Styczen
          defb        29H       ;Luty
          defb        32H       ;Marzec
          defb        31H       ;Kwiecien
          defb        32H       ;Maj
          defb        31H       ;Czerwiec
          defb        32H       ;Lipiec
          defb        32H       ;Sierpien
          defb        31H       ;Wrzesien
          defb        32H       ;Pazdziernik
          defb        31H       ;Listopad
          defb        32H       ;Grudzien
;.COMMENT%
;Kod siedmiosegmentowy komunikatu powitalnego
;                   "CA80"
KO1:      defb        39H,77H,7FH,3FH,0FFH ;CA80

;MC - realizacja pracy krokowej
;[CR] - nacisniecie klawisz CR spowoduje skok do programu uzytkownika, 
; wykonanie 1 rozkazu i powrot do procedury MC.
;[SPAC] - nacisniecie klawisza SPAC spowoduje przejscie do procedury MD 
;z mozliwoscia bezposred. powrotu do MC (nacisniecie klaw. G).
;Nacisniecie nazwy ktoregokolwiek z rejestrow spowoduje przejscie do procedury
; MF z mozliw.bezposredniego powrotu do MC (nacisniecie CR)
;*C - wyswietlenie zawartosci PC uzytkownika i komorki pamieci wskazywanej 
; przez PC - rozkaz do wykonania.
;
;Przykladowy algorytm korzyst. ze zlecenia MC:
;1.[CR]...[CR] - wykonywanie programu uzytkownika rozkaz po rozkazie.
;2.[NAZWA REJESTRU] - przej.do proced. MF przegl.i modyf. rej. procesora)
;3.[CR] - powrot do procedury MC
;4.[SPAC] - przejscie do procedury MD. (przegladanie i modyfikacja komorek pamieci)
;5.[G] - powrot do procedury MC
;6.[CR]...[CR] - jak w pkt. 1
;%
MC:       POP       AF        ;Zlikwidow. adr. powr.
MC1:      LD        HL,(PLOC-1) ;PC- uzytkownika
          RST       CLR       ;Zerow. wyswietlacza
          defb        70H       ;7 mlodszych cyfr
          RST       LADR      ;Wyswietlenie PC
          defb        43H
          LD        A,(HL)    ;Pobranie (PC)
          RST       LBYTE     ;Wyswietlenie (PC)
          defb        20H
          RST       TI1       ;Czekaj na wcisn. klaw.
          JR        NZ,ZMF    ;Inny niz CR lub SPAC
          JR        NC,ZMD    ;Klawisz SPAC
;.COMMENT%
;Wcisnieto klawiisz CR
;Wejscie do programu uzytkownika z wymuszeniem przerwania po wykonaniu jednego rozkazu.  
;Powrot poprzez procedure "RESTAR" do adresu MC1.
;KRP/F4D3 - zostanie umieszcz. w pam. jak nizej
;KROK:    D3F4      ;OUT (0F4H),A
;%
          LD        HL,KRP    ;KRP- OUT (0F4H),A
          LD        (KROK),HL
;.COMMENT%
;RESTAR - powrot z programu uzytkownika do programu MONITORA.
;Podpiecie procedury RESTAR do systemu przerwan.
;%
          LD        HL,RESTAR
          LD        (INTU0),HL ;Inicjacja
;Synchronizacja z przerwaniem NMI
;TIME - licz. binarny zmniejszany w kazdym NMI
          LD        HL,TIME
          LD        A,(HL)
SYN:      CP        (HL)
          JR        Z,SYN     ;Synchronizacja
;Inicjacja kanalu nr. 0 ukladu Z80A CTC
;Kanal zglosi przerwanie po TC0*16=160 taktach zegara. Musi to nastapic
;w trakcie wykonywania pierwszego rozkazu uzytkownika.
          LD        A,CCR0    ;Slowo sterujace
          OUT       (CHAN0),A ;Tryb "TIMER"
          LD        A,TC0     ;Stala TC0
          OUT       (CHAN0),A ;Przerw. po 160 takt.
          NOP                 ;Dolozenie 4 taktow
          JP        GO5       ;Do zlecenia *G
ZMF:
          CALL      MF        ;Zlecenie *F
          JR        MC1
;.COMMENT%
;MD - przegladanie pamieci z mozliwoscia modyfikacji.
;*D[POCZATEK][CR]...[CR] - przegl. do przodu
;           [SPAC]...[SPAC] - przegl. do tylu
;[LICZ. HEX][CR] LUB [SPAC] - modyfikacia pam.
;ZMIENIA: AF,HL,DE,C                    STOS: 11
;%
MD:
          CALL      PARAM     ;Pobranie adr. poczat.
          defb        40H
SU0:      RST       LADR      ;Wysw. adresu poczatk.
          defb        43H
          LD        A,(HL)    ;Pobranie komorki pam.
          RST       LBYTE     ;Wyswietlenie (HL)
          defb        20H
          RST       TI1       ;Pobr. pierw. znaku
          JR        C,SU1     ;Wcisnieto CR
SU2:      DEC       HL        ;Do tylu
          JR        Z,SU0     ;Wcisnieto SPAC
          INC       HL        ;Odtworzenie HL
          CP        10H       ;Czy cyfra szesnast.
          RET       NC        ;Inny niz cyfra
          LD        C,A       ;Ochrona cyfry
          RST       CLR       ;Zerowanie wyswietl.
          defb        20H
          CALL      CO1       ;Wysw. pirwszej cyfry
          LD        A,C       ;Odtw. cyfry
          EX        DE,HL     ;Ochrona HL
          CALL      PARA1     ;Pobranie drugiej cyfry
          EX        DE,HL     ;Odtworzenie HL
          LD        (HL),E    ;Ust. nowej wart.
          JR        NC,SU2    ;Wprow. zakoncz. SPAC
;Wprowadzanie zakonczono klawiszem CR
SU1:      INC       HL        ;Do przodu
          JR        SU0
;.COMMENT%
;ME - wpisanie stalej do zadanego obszaru pamieci
;*E[OD][SPAC][DO][SPAC][STALA][CR]
;WEJ: C=2
;ZMIENIA: AF,BC,DE,HL                   STOS: 11
;%
ME:       INC       C         ;3 parametry
          CALL      EXPR      ;Pobranie parametrow
          defb        40H
          POP       BC        ;Stala
          POP       DE        ;Do
          POP       HL        ;Od
ME1:      LD        (HL),C    ;Wpisanie stalej
          CALL      HILO      ;Czy DE>=HL
          JR        NC,ME1    ;DE>=HL
          RET
;.COMMENT%
;MF - przegladanie i modyfikacja rej. procesora
;Procedura MF sklada sie z dwoch czesci
;MF: Wyswietla wskazniki sygn. S,Z,H,P,N,C umozliw. latwa modyfikacje Z i CY.
;MF1: Wyswietlanie zawartosci rejestrow A,F,B,C
;     D,E,H,L,PC,SP,IX,IY z mozliw. modyfikacji.
;
;ZMIENIA: AF,HL,BC,DE                   STOS: 11
;MF: *F - Wyswietlenie wskaznik. sygnalizacyj.
;Wciskanie klaw. 0-3 powoduje:
;[0] - zerowanie wskaznika Z
;[1] - ustawienie wskaznika Z
;[2] - zerowanie wskaznika CY
;[3] - ustawienie wskaznika CY
;[CR] - wyjscie z procedury
;Wcisniecie nazwy dowolnego rej. spowoduje
;przejscie do MF1:
;MF1: [NAZWA REJ.].... wyswietlanie nazw rej. i ich zawartosci.
;     [CR] - wyjscie z procedury
;[SPAC][NOWA WART.][CR] - ustaw. nowej zawart. wybranego rejestru
CAR:      CP        4         ;Czy ustaw. wskaz. CY
          JR        NC,MF1    ;Nie ustawic
          RRA                 ;CY:=BIT0
          LD        A,B
          RLA                 ;Ustawienie CY
ZAP:      LD        (DE),A    ;Zapamietanie wskaznik.
;Wejscie do procedury MF
;
MF:
          RST       CLR       ;Zerow. wyswietlacza
          defb        70H       ;7 mlodszych cyfr
          LD        HL,TFLAG ;Tablica wskaznikow
          LD        DE,FLOC   ;Adr. rej. F uzytkow.
          LD        B,8       ;Licznik przsuniec
          LD        A,(DE)    ;Pobranie rej. F
          AND       0D7H      ;Maskow. bitow B5,B3
WYSW:     RLA
          JR        NC,ZER    ;Wskaznik=0
          LD        C,(HL)    ;Pobr. symbolu wskaz.
          PUSH      AF        ;Ochrona AF
          CALL      COM1      ;Wysw. symbolu
          POP       AF        ;Odtworz. AF
ZER:      INC       HL        ;Adr. nast. symbolu
          DJNZ      WYSW
          LD        A,(DE)    ;Pobranie rej. F
          RLA
          RLA                 ;Wyizolowanie wsk. Z
          LD        C,A       ;Dla wskaznika Z
          LD        A,(DE)    ;Pobr. rej. F uzytkow.
          RRA                 ;Wyizolowanie wsk. CY
          LD        B,A       ;Dla wskaznika CY
          RST       TI1       ;Pobierz znak
          CP        2         ;Czy ustaw. wsk. Z ?
          JR        NC,CAR    ;Nie ustawic
          RRA                 ;CY:=bit B0
          LD        A,C
          RRA
          RRA                 ;Ustawienie wsk. Z
          JR        ZAP       ;Zapamietaj rej. F
;Czesc II  zlecenia *F
MF1:
          LD        D,A       ;Zapamiet. nazwy rej.
          RST       CLR       ;Zerow. 7 mlodsz. cyfr
          defb        70H
          LD        C,D
          CALL      CO        ;Wysw. nazwy rejestru
          defb        15H
          LD        A,D
          LD        HL,ACT1   ;Adr. tab. ACT1
          LD        BC,LACT1 ;Dlugosc tablicy
          CPIR                ;Przeszukanie ACT1
          JR        NZ,X4     ;Gdy nie znaleziono
          LD        C,(HL)    ;Nazwa rej. z ACT1
          CALL      COM       ;Wyswietl. nazwy
          defb        15H
;Spr. czy ostatnio wcisniety znak jest rzeczywiscie nazwa rejestru
X4:       LD        A,D       ;Przeszuk. tab. ACTBL
          LD        HL,ACTBL-3
          LD        C,NREGS+1 ;Dlugsc ACTBL+1
X0:       INC       HL
          INC       HL
          INC       HL
          DEC       C
          RET       Z         ;Nazwa falszywa
          CP        (HL)
          JR        NZ,X0
;Nazwa legalna
          CALL      DREG      ;Wyswiet. zawart. rej.
          RST       TI1
          RET       C         ;Wroc gdy CR
          JR        NZ,MF1    ;Inny niz SPAC
;.COMMENT%
;Wcisniwto klawisz SPAC - zmiana zawartosci rejestru.%
          RST       CLR       ;Ust. PWYS=40H
          defb        40H
          INC       B
          JR        NZ,BIT16 ;Rej. 16 bitowy
          RST       CLR       ;Ust. PWYS=20H
          defb        20H
BIT16:    CALL      PARAM1    ;Pobranie nowej wart.
          RET       NC        ;Wroc gdy nie CR
          LD        A,L
          LD        (DE),A    ;Zapam. mlodsz. bajtu
          DEC       B
          JP        M,X8      ;Rej. 8 bitowy
          INC       DE        ;Rej. 16 bitowy
          LD        A,H       ;Starszy bajt
          LD        (DE),A    ;Zapamietanie
X8:       RST       TI1       ;Pobr. nast. nazwy
          JR        MF1
;.COMMENT%
;DREG - procedura pomocnicza zlecenia *F
;Wylicza adres polozenia rej. uzytkownika a nastepnie wyswiela jego zawartosc.
;WEJ: HL - adres pod ktorym przechowywana jest nazwa rej. w tablicy ACTBL
;WYJ: B=0FFH to DE - wskazuje adres rej. 8 bit.
;     B=0 to DE - wskazuje adres mniej znacz.  bajtu rej. 16 bitowego.
;ZMIENIA: AF,HL,DE,B                    STOS: 9
DREG:
          LD        D,MTOP    ;Starszy bajt adr.
          INC       HL
          LD        E,(HL)    ;Mlodszy bajt adr.
          INC       HL
          LD        B,(HL)    ;B=0 - Rej. 8 bitowy
                              ;B=1 - Rej.16 bitowy
          LD        A,(DE)    ;Pobr. mlodsz. bajtu
          RST       LBYTE     ;Wysw. mlodsz. bajtu
          defb        20H
          DEC       B
          RET       M         ;Gdy rej. 8 bitowy
          INC       DE        ;Rej. 16 bitowy
          LD        A,(DE)    ;Pobr. starsz. bajtu
          RST       LBYTE     ;Wysw. starsz. bajtu
          defb        22H
          DEC       DE        ;Wskazuje mlod. bajt
          RET
;.COMMENT%
;TFLAG - tablica wskaznikow sygnalizacyjnych zawiera kody siedmiosegmentowe 
; wskaznikow sygnal. wysw. na wyswietlaczu.
;%
TFLAG:    defb        6DH,5CH,0,76H       ;SO-H
          defb        0,73H,54H,39H       ;-PNC
;.COMMENT%
;ACT1 - tablica zawiera kody tablicowe (TKLAW) oraz kody siedmioseg. 
;rej. S,L,H,IX,IY.
;PRZYKLAD:
;         defb        5,6BH     ;IX/5
;5 - kod tablicowy klawisza IX
;6BH - kod siedmioseg. znaku IX
;%
ACT1:     defb        5,6BH     ;IX/5
          defb        6,72H     ;IY/6
          defb        7,6DH     ;S/7
          defb        8,76H     ;H/8
          defb        9,38H     ;L/9
          defb        GKLAW,73H ;P/GKLAW
LACT1:     EQU       $-ACT1
;.COMMENT%
;ACTBL - tabl.zawierajaca nazwe legalnego rejestru (kod tablicowy odpow. klaw.)
; mniej znaczacy bajt adr. wskazujacego polozenie zawartosci rej. oraz 
; dlugosc rej.(0-8bitow 1-16bitow)
ACTBL:    defb        0AH,ALOC AND 0FFH,0 ;A/0A
          defb        0BH,BLOC AND 0FFH,0 ;B/0B
          defb        0CH,CLOC AND 0FFH,0 ;C/0C
          defb        0DH,DLOC AND 0FFH,0 ;D/0D
          defb        0EH,ELOC AND 0FFH,0 ;E/0E
          defb        0FH,FLOC AND 0FFH,0 ;F/0F
          defb        08H,HLOC AND 0FFH,0 ;H/08
          defb        09H,LLOC AND 0FFH,0 ;L/09
          defb  GKLAW,PLOC-1 AND 0FFH,1 ;P/10
          defb    07H,SLOC-1 AND 0FFH,1 ;S/07
          defb    5H,IXLOC-1 AND 0FFH,1 ;IX/5
          defb    6H,IYLOC-1 AND 0FFH,1 ;IY/6
NREGS:     EQU       ($-ACTBL)/3
;.COMMENT%
;MG - wejscie do programu uzytkownika
;G[CR] - wejscie w/g aktualnego PC uzytkownika
;G[SPAC][PU1][CR] - wejscie j/w z zastaw. pulapki
;G[SPAC][PU1][SPAC][PU2][CR] - j/w lecz 2 pulapki
;G[ADRW][CR] - skok do adresu wejscia [ADRW]
;G[ADRW][SPAC][PU1][CR] - j/w z zastaw. pulapki
;G[ADRW][SPAC][PU1][SPAC][PU2][CR]-j/w lecz 2 pul.
;Po napotkaniu ktorejkolwiek z pulapek nastepuje
;przejscie do programu MONITORA i wykonanie
;procedury RESTAR.
;%
MG:       POP       AF        ;Zlikwidowanie adr. powr.
          CALL      TI        ;Pobr. pierwszego znaku
          defb        40H
          JR        Z,GOA     ;CR lub SPAC
          CALL      PARA1     ;Pobranie ADRW
          LD        (PLOC-1),HL ;PC := ADRW
GOA:      JR        C,GO4     ;Wcisnieto CR
;Pobranie 1 lub 2 pulapek
GO1:      LD        C,KRESKA ;Symbol pulapki
          CALL      COM       ;Wyswietlenie symbolu
          defb        14H
          LD        B,2       ;Max. 2 pulapki
PU2:      CALL      PARAM     ;Pobranie pulapki
          defb        40H
          PUSH      HL        ;Zapamietanie pulapki
          DEC       B         ;Nie zmienia CY !
          JR        C,TRA1    ;CR -zastaw pobr. pulap.
          JR        NZ,PU2
;Obsluga bledu systemowego
 ERROR2:  ; 487h
          LD        SP,TOS    ;Stos systemowy
          RST       CLR       ;Zerowanie wyswietl.
          defb        80H
          LD        HL,KO2    ;Adr. komunikatu "Err"
          CALL      PRINT     ;Wyswiet. "Err"
          defb        35H
          JP        START1    ;Pobierz kolejne zlec.
;.COMMENT%
;Zastawienie 1 lub 2 pulapek
;Zastawienie pulapki polega na sztucznym wstawieniu do programu uzytkownika 
;rozkazu RST 30H. Wykonanie tego rozkazu przez program uzytkownika spowoduje 
;przejscie do procedury RESTAR programu MONITORA. Procedura ta odtwarza komorki
;pamieci do ktorych wpisano w sposob sztuczny rozkaz RST 30H. Aby odtworzenie 
;bylo zadaniem wykonywalnym zarowno adres pulapki jak i zawartosc komorki
;pamieci wskazywana przez ten adres musza zostac zapamietane - co realizuje
;ponizszy ciag rozkazow. Pulapke mozna ustawic wylacznie w pamieci typu RAM.
;Informacja niesiona przez rej. B:
;B=0 - byly dwie pulapki
;B=1 - byla jedna pulapka
TRA1:     LD        HL,TLOC   ;Adr. przechowyw. pulap.
TRA2:
          POP       DE        ;Adres pulapki
          LD        (HL),E
          INC       HL
          LD        (HL),D    ;Zapamietanie adr. pulap.
          INC       HL
          LD        A,(DE)
          LD        (HL),A    ;Zap. komorki pamieci
          LD        A,RST30   ;Rozkaz RST 30H
          LD        (DE),A    ;Zastawienie pulapki
          INC       HL
          LD        A,B
          INC       B
          OR        A         ;Ustawienie wskaznikow
          JR        Z,TRA2    ;Ustaw 2 pulapke
GO4:      RST       CLR       ;Wygaszenie wyswietlacza
          defb        80H
;GSTAT=0 - sygnalizuje wykonywanie progr. uzytkow
GO5:      XOR       A         ;Zerowanie A
          LD        (GSTAT),A ;Zaznacz. prog. uzytkow.
          OUT       (RESI),A ;Kasow. zglosz. przerwan.
          JP        EXIT      ;Wejscie do prog. uzytkow.
;.COMMENT%
;M3 - wymiana rejestrow procesora
;Wymiana rejestrow glownych na pomocnicze i odwr.
;ZMIENIA: AF,HL,DE,BC                   STOS: 9
;*3[CR]
M3:       RST       TI1       ;Czy CR
          JR        NC,ERROR2 ;Nie CR
;Pobranie rej. glownych uzytkownika
          LD        SP,ELOC
          POP       DE        ;Pobranie DE
          POP       BC        ;BC
          POP       AF        ;Pobranie AF
          LD        HL,(LLOC) ;Pobranie HL
;Wymiana na rej. pomocnicze
          EX        AF,AF'
          EXX
;Odtworzenie rejestrow glownych uzytkownika
          LD        (LLOC),HL ;Odtworzenie HL
          PUSH      AF
          PUSH      BC
          PUSH      DE        ;Odtworzenie AF,BC,DE
          JP        START     ;Ustaw. SP w START.
;.COMMENT%
;M7 - inicjacja systemu lub ustaw. parametrow transmisji magnetofonowej.
;A. Inicjacja systemu CA80 (skok do adr. 0000H)
;*7[CR]
;B. Ustawienie parametrow transmisji magnetof.
;*7[MAGSP DLUG][CR]
;DLUG - dlugosc bloku danych <1...0FFH>
;MAGSP - szybkosc transmisji magnetofonowej.
M7:       RST       CLR       ;Ustawienie PWYS
          defb        40H
          RST       TI1
          JP        C,CA80    ;Inicjacja systemu
          CP        10H       ;Tylko cyfry szesnastkow.
          JR        NC,ERROR2
          CALL      PARA1     ;Pobranie parametrow
          JR        NC,ERROR2 ;Gdy SPAC
          LD        (DLUG),HL ;Zapisanie paramet
          RET
;.COMMENT%
;M9 - poszukiwanie slowa 16-to bitowego lub 8-mio bitowego.
;*9[SLOWO][SPAC][ADRES POCZATKU][CR]
;Jesli bardziej znaczacy bajt [SLOWO]#0 to poszukiwanie slowa 16-to bitowego.
;Jesli bardziej znaczacy bajt [SLOWO]=0 to poszukiwanie slowa 8-mio bitowego.
;Zlecenie poszukuje [SLOWO] w 16kb pamieci poczawszy od adresu poczatkowego.
; Po znalezieniu wywolana zostaje procedura *D. Powrot do procedury *9 i 
; poszukiwanie dalszych slow po nacisnieciu klawisza "G".
M9:       CALL      EXPR      ;Pobierz dwa parametry
          defb        40H
          LD        BC,4000H ;Obszar 16kb
          POP       HL        ;Adres poczatku
M91:      POP       DE        ;Slowo do znalezienia
M90:      LD        A,D
          OR        A         ;Czy slowo 16 bitow ?
          JR        NZ,SLOW16 ;Slowo 16 bitowe
          LD        A,E       ;Slowo 8 bitowe
SLOW16:   CPIR                ;Poszukiw. pierwsz. bajtu
          RET       PO        ;Nie znaleziono
          LD        A,D
          OR        A         ;Czy slowo 8 bitowe
          JR        Z,SLOW8   ;Slowo 8 bitowe
          LD        A,E       ;Slowo 16 bitowe
          CP        (HL)      ;Spraw. 2 bajtu
          JR        NZ,M90    ;Drugi bajt do kitu
SLOW8:    DEC       HL        ;Na pierwszy bajt
          PUSH      DE        ;Ochrona DE
          CALL      SU0       ;Wywolanie zlec. *D
          INC       HL        ;Szuk. dalsze slowa
          JR        M91
;.COMMENT%
;MB - przesuniecie obszaru pamieci
;*B[ADR1][SPAC][ADR2][SPAC][ADR3][CR]
;Zlecenie powoduje przesuniecie obszaru <ADR1,ADR2> do obszaru rozpoczynajacego
 ; sie od adresu ADR3. Przesuwanie jest inteligentne tzn. ADR3 moze
;lezec zarowno wewnatrz <ADR1,ADR2> jak i poza tym obszarem.(przesow zawsze 
 ;poprawny). Musi byc spelnione: ADR1=<ADR2 - w przeciwnym
;razie zlecenie sygnalizuje blad.
MB:       INC       C         ;3 parametry
          CALL      EXPR      ;Pobranie parametrow
          defb        40H
          POP       BC        ;ADR3
          POP       HL        ;ADR2
          POP       DE        ;ADR1
          OR        A         ;CY=0
          PUSH      HL        ;ADR2
          SBC       HL,DE     ;ADR2-ADR1
          JP        C,ERROR2   ;Gdy ADR2<ADR1
          EX        (SP),HL   ;(SP) - dlugosc
          PUSH      HL        ;ADR2
          PUSH      DE        ;ADR1
          SBC       HL,BC     ;ADR2-ADR3
          JR        C,PRZOD   ;ADR2<ADR3
          POP       HL
          PUSH      HL        ;ADR1
          SBC       HL,BC     ;ADR1-ADR3
          JR        NC,PRZOD ;ADR1>=ADR3
;ADR1< ADR3< ADR2
;Przesuwanie do tylu
          POP       HL        ;ADR1
          POP       DE        ;ADR2
          POP       HL
          PUSH      HL        ;Dlugosc
          ADD       HL,BC     ;Dlugosc+ADR3
          EX        DE,HL     ;DE - Dlugosc+ADR3
                              ;HL - ADR2
          POP       BC        ;Dlugosc
          INC       BC        ;Dlugosc+1
          LDDR
          RET
PRZOD:
          POP       HL        ;ADR1
          LD        E,C
          LD        D,B       ;DE := ADR3
          POP       BC        ;ADR2
          POP       BC        ;Dlugosc
          INC       BC        ;Dlugosc+1
          LDIR
          RET
;.COMMENT%
;MWCIS - procedura bezwarunkowego przejscia do poczatku petli glownej programu
;MONITORA (etykieta START).
;Przejscie z programu uzytkownika do programu MONITORA mozna wymusic w dowolnej
 ; chwili wciskajac klawisz "M". Jesli procedurra obslugi przerwania NMI
  ;stwierdzi, ze klawisz "M" jest wcisniety to nastepuje skok do przedstawionej
;nizej procedury MWCIS.
MWCIS:
          DI                  ;Blokada przerwan
;Inicjacja obszaru RAM <APWYS,NMIU>
          LD        HL,TNMIU
          LD        DE,NMIU
          LD        BC,LIOCA
          LDDR
;(GSTAT)=0 - wykonywany program uzytkownika
;(GSTAT)#0 - wykonywany program MONITORA
          LD        A,(GSTAT)
          OR        A
          JP        NZ,START ;Wyk. program MONITORA
;Wykonywany program uzytkownika
;Odtw. rej. angazowanych w procedurze NMI
          POP       BC
          POP       DE
          POP       HL
          POP       AF        ;Odtw. AF,HL,DE,BC
;.COMMENT%
;RESTAR - procedura przejscia z programu uzytkow.do programu MONITORA.
;Procedura powoduje:
;1. Zapamietanie stanu procesora uzytkownika w obszarze pamieci <TOS,PLOC>
;2. Likwidacje wszystkich (1 lub 2) pulapek.
;Jesli ktorakolwiek z pulapek byla zastawiona to nastepuje dobicie kropki do 
 ;najstarszej cyfry wyswietlacza i oczekiwanie na wcisn.dowolnego klawisza.
;Wcisniecie spowoduje skok do etykiety "START"
;Jesli zadna z pulapek nie byla zastawiona to nastepuje badanie stanu komorki 
 ;pamieci o adresie "KROK/FFA2"
;3.Jesli (KROK)=0 to skok do etykiety START
;4.Jesli (KROK)#0 to (KROK):=0 i (KROK+1):=0 - likwidacja pracy krokowej po 
 ;czym skok do etykiety MC1: (zlecenie MC)
;Schowanie stanu procesora uzytkow. na stos
RESTAR:
          PUSH      HL
          PUSH      DE
          PUSH      BC
          PUSH      AF
          PUSH      IX
          PUSH      IY        ;Schow. IY,IX,AF..HL
;<EXIT-1,TOS> - obszar przechowyw. rej. uzytkow.
          LD        DE,EXIT   ;Adr. poczatkowy
          LD        A,D       ;A#0
;(GSTAT)#0 - wykonyw. jest program MONITORA
          LD        (GSTAT),A
;.COMMENT%
;SP - wsk. mlodszy bajt IY uzytkow. (patrz wyzej)
;SP+11 - wskazuje rej. H
;SP+12 - wsk. mlodszy bajt rej. PC uzytkownika
;SP+13 - wsk. starszy bajt rej. PC uzytkownika
;SP+14 - stos uzytkownika przed napotkaniem
;         pulapki lub rozkazu RST 30H !
;%
          LD        HL,14
          ADD       HL,SP     ;HL- stos uzytkownika !
          EX        DE,HL     ;HL=EXIT
                              ;DE=stos uzytkownika
;Zapamietanie SP,IY,IX,AF,BC,DE uzytkownika
;W obszarze <EXIT-1,ELOC>
          LD        B,6       ;Gdyz SP,IY,IX,AF,BC,DE
RST0:     DEC       HL
          LD        (HL),D    ;Starszy bajt
          DEC       HL
          LD        (HL),E    ;Mlodszy bajt
          POP       DE        ;Kolej. IY,IX,AF,BC,DE,HL
          DJNZ      RST0
;DE - zawartosc rej. HL uzytkownika
;SP - wskazuje PC uzytkownika !
;HL - wskazuje komorke pamieci o adr. ELOC=TOS !
          POP       BC        ;Rejestr PC uzytkownika
          LD        SP,HL     ;Ustawienie stosu system.
                              ;HL=TOS
          LD        L,LLOC AND 0FFH ;HL=adr. LLOC
;Zapamietanie rej. HL uzytkownika
          LD        (HL),E    ;Mlodszy bajt HL
          INC       HL
          LD        (HL),D    ;Starszy bajt HL
;.COMMENT%
;BC - zawiera PC uzytkownika
;Jesli napotkano pulapke to rej. PC nalezy zmniej.o 1, gdyz PC wskazuje wowczas
 ; pierwsza komorke pamieci po rozkazie RST 30H a powinien wkazywac
;rozkaz RST 30H !
          DEC       BC        ;Zalozenie ze pulapka
          LD        L,TLOC AND 255 ;HL=TLOC
;.COMMENT%
;Kryterium odkrycia pulapki jest nastepujace:
;Jesli przyczyna wejscia do RESTAR byla pulapka
;to musi byc spelnione:
;BC=(TLOC+1)(TLOC) - PULAPKA 1
;lub
;BC=(TLOC+4)(TLOC+3) - PULAPKA 2
;Sprawdzenie powyzszego warunku.
;%
          LD        D,2       ;Sprawdz. 2 pulapek
POWTR:    LD        A,(HL)
          XOR       C         ;Mlodsze bajty rowne ?
          INC       HL
          JR        NZ,NIER   ;Nie rowne
          LD        A,(HL)
          XOR       B         ;Starsze bajty rowne ?
          JR        Z,RST1    ;Przycz. byla pulapka !
NIER:     INC       HL
          INC       HL        ;HL=TLOC+3
          DEC       D
          JR        NZ,POWTR
;.COMMENT%
;Przyczyna wejscia do RESTAR bylo wcisniecie klaw. "M" lub wykonanie 
 ;rozkazu RST 30H ustawionego przez uzytkownika - nie przez zlec.*G !
          INC       BC        ;Odtworzenie PC uzytk.
;Schowanie PC uzytkownika
RST1:
          LD        L,(PLOC-1) AND 255
          LD        (HL),C    ;Mlodszy bajt PC
          INC       HL
          LD        (HL),B    ;Starszy bajt PC
;.COMMENT%
;Informacja niesiona przez rej. D jest nastep:
;D=0 - nie bylo pulapki
;D=1 - byla pulapka nr. 2
;D=2 - byla pulapka nr.1
;%
;Kasowanie pulapek
          LD        E,2       ;2 pulapki
          INC       HL        ;Wskazuje TLOC
TRP:      LD        C,(HL)
          XOR       A         ;Zerowanie A
          LD        (HL),A    ;Zerowanie
          INC       HL
          LD        B,(HL)    ;BC-adr. pulapki
          LD        (HL),A    ;Zerowanie
          INC       HL
          LD        A,(HL)
          LD        (BC),A    ;Odtw. (PULAPKA)
          INC       HL        ;Wskazuje TLOC+3
          DEC       E
          JR        NZ,TRP
;.COMMENT%
;Jesli pulapek nie bylo to powyzsza petla spowoduje niszkodliwe, dwukrotne 
 ;wpisanie informacji do komorki pam. o adr. 0000H. W CA80 jest
;to obszar pamieci stalej - EPROM.
          LD        A,D
          CALL      EMUL      ;Spraw. czy emulator
          LD        A,D
          OR        A
          JR        NZ,PUL    ;Byla pulapka
          LD        A,(KROK)
          OR        A
          JP        Z,START   ;Nie praca krokowa
;Praca krokowa
;.COMMENT%
;ZCHAN/3H - slowo sterujace dla kanalu 0 ukladu
;Z80A CTC.  Powoduje zerowanie "TIMERA".(MIK04)
          LD        A,ZCHAN
          OUT       (CHAN0),A ;Zerow. kanalu 0
;Likwidacia pracy krokowej
          LD        HL,0
          LD        (KROK),HL ;Likwidacja
;Realizacja skoku do MC1 (zlec. MC) z jednocz.
;wykonaniem rozkazu RETI.
          LD        HL,MC1
          PUSH      HL        ;Na stos
          RETI                ;Dla potrzeb Z80A CTC !
;Czekanie na wcisniecie klawisza -byla pulapka
PUL:
          LD        HL,BWYS+7 ;Najstarsza cyfra
          SET       KROP,(HL) ;Zaswiecenie kropki
          CALL      CIM       ;Czek. na wcis. klaw.
          JP        START     ;Do wejsc. glownego
;.COMMENT%
;EMUL - skok do emulatora pod warunkiem,ze PA2=1.
;Wywolanie EMUL nastepuje z procedury RESTAR lub START.
;REJ. A=<0,3> - wywolanie z procedury RESTAR
;         A=0 - nie bylo pulapki
;         A=1 - byla pulapka nr.2
;         A=2 - byla pulapka nr.1
;Rej. A=0FFH - wywolanie z procedury START
EMUL:
          LD        (LCI-1),A ;Zapamietanie rej A
          IN        A,(PA)    ;Port 8255
          AND       1         ;Czy PA2=1 ?
          RET       Z         ;Gdy PA2=0
          JP        EM        ;Skok do emulatora
;.COMMENT%
;Tablica inicjacji obszaru RAM angazowanego
;przez CA80.
;%
TRAM:
          defw       (TOS-27H)   ;Stos uzytkownika
;Wejscie do programu uzytkownika
          POP       DE        ;EXIT
          POP       BC
          POP       AF
          POP       IX
          POP       IY
          POP       HL
          LD        SP,HL
          NOP                 ;KROK
          NOP
          LD        HL,HLUZYT
          EI
          JP        PCUZYT
;Pulapki
          defw       0         ;Pulapka1
          defb       0
          defw       0         ;Pulapka2
          defb       0
;Parametry wspolpracy z magn.
          defb        16        ;DLUG
          defb        25H       ;MAGSP
;Klucze programowe
          defb        -1        ;GSTAT
          defb        -1        ;ZESTAT
;Skoki posrednie
          JP        800H      ;M8
          JP        ERROR2     ;ERRMAG
          JP        806H      ;EM
          JP        803H      ;RTS
;Systemowe skoki posrednie
;Inicjowane wraz z wcisnieciem klaw. "M"
IOCA:     defw  PWYS ; APWYS
          JP        CSTSM     ;CSTS
          JP        CIM       ;CI
          JP        RESTAR    ;AREST
TNMIU:    RET                 ;NMIU
LIOCA:     EQU       $-IOCA
          defw       0         ;c.d. NMIU
          JP        ERROR2     ;INTU
KTRAM:     EQU       $-1
LTRAM:     EQU       $-TRAM

;Wejscie do EPROM uzytkownika U11 po nacisnieciu *89 w CA80
;Adres wejscia do WEJU11/603 pod adresem 0836H - MIK06 str.139
WEJU11: LD      A,(8001H) ;Bajt testujacy
        CP      0AAH    ;Czy jest EPROM ?
        JP      NZ,ERROR2 ;Brak EPROM
        JP      8002H   ;Jest EPROM w U11
        defw      -1,-1
        defw      -1,-1
        defw      -1,-1
        defb      -1,-1,-1

;*******************************************
;         O B S L U G A  M A G N E T O F O N U
;*******************************************

;LSYNCH - ilosc bajtow synchronizacji
;MARK - wyroznik poczatku rekordu
;ILPR - ilosc probek dla pol bitu
LSYNCH:    EQU       20H
MARK:      EQU       0E2FDH
ILPR:      EQU       20
LOW1:      EQU       ILPR-(ILPR/2)-1
HIG1:      EQU       ILPR+ILPR/2-1
LOW2:      EQU       2*ILPR-(ILPR/2)-1
HIG2:      EQU       2*ILPR+ILPR/2-1
;
;.COMMENT%
;M4 - zapis na magnetofon Zlecenie powoduje zapisanie na magnetofon obsza-
;ru pamieci <ADR1,ADR2> i nadanie mu nazwy [NAZWA]
;*4[ADR1][SPAC][ADR2][SPAC][NAZWA][CR]
M4:       INC       C         ;3 Parametry
          CALL      EXPR
          defb        40H
          POP       BC
          LD        B,C       ;B - nazwa
          POP       DE        ;ADR2
          POP       HL        ;ADR1
;.COMMENT%
;ZMAG - procedura systemowa
;         Zapisanie obszaru pamieci na magnetofon.
;WEJ:     B - nazwa
;         HL - ADR1
;         DE - ADR2
;WYJ: obszar <ADR1,ADR2> zapisany zostanie na
;magnetofon pod nazwa [NAZWA].
;ZMIENIA: AF,HL,C             STOS: 13
;
;Budowa rekordu:
;MARK,NAZWA,DLUG,ADRES,-SUMN,BLOK DANYCH,-SUMD.
;MARK - wyroznik poczatku REKORDU
;NAZWA - nazwa zbioru zapisywanego na magnet.
;DLUG - dlugosc bloku danych
;SUMN - suma kontrolna naglowka <NAZWA,ADRES>
;SUMD - suma kontrolna bloku danych.
;<PIERWSZY BAJT,OSTATNI BAJT BLOKU DANYCH>
;%
ZMAG:
          CALL      SYNCH     ;Bajty synchronizacji
          PUSH      BC        ;Nazwa na stosie
WR0:      PUSH      HL        ;Ochrona HL
          LD        A,(DLUG) ;Dlugosc bloku danych
          LD        C,A
          LD        B,0
;Wyliczanie dlugosci bloku danych. Ostatni blok moze byc krotszy niz "DLUG".
WR1:      INC       B
          DEC       C
          JR        Z,WR2
          CALL      HILO      ;HL:=HL+1 i DE-HL
          JR        NC,WR1    ;DE>=HL
;Rej. B - wyliczona dlugosc bloku danych.
WR2:      PUSH      DE        ;Ochrona DE
          LD        HL,MARK   ;Wyroznik rekordu
          CALL      PADR      ;Zapisanie MARK na mag.
          POP       DE        ;ADR2
          POP       HL        ;ADR1
          POP       AF
          PUSH      AF        ;A - nazwa
          PUSH      DE        ;Ochrona DE
          LD        E,A       ;Nazwa
          LD        D,0       ;Zerow. sumy kontrolnej
          CALL      PBYT      ;Zapisanie nazwy
          LD        A,E       ;Nazwa
          RST       LBYTE     ;Wyswietlenie nazwy
          defb        25H
          LD        A,B       ;Dlug. bloku danych
          CALL      PBYT      ;DLUG - na magnetofon
          CALL      PADR      ;Zapis. adresu ladowania
          RST       LADR      ;Wysw. adr. ladowania
          defb        40H
          XOR       A         ;Zerowanie A
          SUB       D         ;-SMUN - sum kontr. nagl.
          CALL      PBYT      ;Zap. -SUMN
          LD        D,0       ;Zerowanie SUMD
;Zapisanie bloku danych na magnetofon
WR3:      LD        A,(HL)    ;Pobranie danej
          CALL      PBYT      ;Zapisanie danej
          INC       HL        ;Adr. nastepnej danej
          DJNZ      WR3
;SUMD - suma kontrolna bloku danych.
          XOR       A         ;A=0
          SUB       D         ;-SUMD
          CALL      PBYT      ;-SUMD na magnetofon
          POP       DE        ;Adr. konca
          DEC       HL
          CALL      HILO      ;Czy DE>=HL
          JR        NC,WR0    ;DE>=HL
;DE<HL - koniec zapisywania
          POP       BC        ;Zdjecie nazwy
          RET
;.COMMENT%
;M5 - zapisanie rekordu EOF na magnetofon
;*5[ADR.WEJ.][SPAC][NAZWA][CR]
;ADR.WEJ. - adres wejscia do programu o nazwie [NAZWA]
;Budowa rekordu EOF:
;MARK,NAZWA,DLUG=0,ADR.WEJ.,-SUMN
;ZMIENIA: AF,D,C                        STOS: 11
M5:       CALL      EXPR      ;Pobranie 2 parameteow
          defb        40H
          POP       BC
          LD        B,C       ;Nazwa
          POP       HL        ;Adr. wejscia
;.COMMENT%
;ZEOF - procedura systemowa Zapisanie rekordu EOF na magnetofon.
;WEJ: HL - adres wejscia do programu o nazwie podanej w rej. B.
;     B  - nazwa programu
;WYJ: zapisanie rekordu EOF
;ZMIENIA: AF,C,D                        STOS: 7
ZEOF:     PUSH      HL        ;Ochrona HL
          CALL      SYNCH     ;Bajty synchronizacji
          LD        HL,MARK   ;Wyroznik pocz. rekordu
          CALL      PADR      ;MARK - na magnet.
          LD        A,B       ;Nazwa
          LD        D,0       ;Zerow. sumy kontrolnej
          CALL      PBYT      ;Zapis. nazwy
          XOR       A         ;A=0
          CALL      PBYT      ;DLUG=0
          POP       HL        ;Odtw. ADR. WEJ.
          CALL      PADR      ;ADR. WEJ. - na magnet.
          XOR       A         ;A=0
          SUB       D         ;-SUMN
          JR        PBYT      ;-SUMN - na magnet.
;.COMMENT%
;SYNCH - procedura pomocnicza
;Zapisuje rekord synchronizacji bedacy ciagiem 32 bajtow o wartosci 00H.
;WEJ: -
;WYJ: zapis 32 bajtow 00H na magnetofon.
;ZMIENIA: AF                            STOS: 6
SYNCH:    PUSH      BC        ;Ochrona BC
          LD        B,LSYNCH ;Ilosc bajtow
PBX:      XOR       A         ;A=0
          CALL      PBYTE
          DJNZ      PBX
          POP       BC
          RET
;.COMMENT%
;PADR - procedura pomocnicza  Zapis rej. HL na magnetofon.
;WEJ: HL - dana do zapisania
;WYJ: zapisanie stanu rej. HL na magnetofon
;         D - aktualny stan sumy kontrolnej.
;ZMIENIA: AF,C,D                        STOS: 6
PADR:     LD        A,L
          CALL      PBYT      ;Zapisanie rej. L
          LD        A,H
;Zapisanie rej. H
;.COMMENT%
;PBYT - procedura pomocnicza
;Zapisanie rej. A na magnetofon.
;Obliczanie sumy kontrolnej w rej. D [D:=D+A]
;WEJ: A - dana do zapisania
;WYJ: zapisanie rej. A na magnet.
;  D - aktualny stan sumy kontrolnej
;ZMIENIA: AF,C,D                        STOS: 5
;%
PBYT:     LD        C,A       ;Ochrona rej. A
          ADD       A,D       ;Suma modulo256
          LD        D,A       ;Suma kontrolna
          LD        A,C       ;Odtw. rej. A
;.COMMENT%
;PBYTE - procedura pomocnicza
;Dzialanie jak PBYT lecz nie jest obliczana
;suma kontrolna.
;ZMIENIA: AF                            STOS: 5
;%
PBYTE:    PUSH      DE
          PUSH      BC        ;Ochrona DE,BC
          LD        C,A       ;Dana do zapisania
          LD        E,9       ;Ilosc bitow
BIT1:     CALL      GJED      ;Generowanie jedynki
BIT4:     CALL      GZER      ;Generowanie zera
BIT3:     DEC       E
          JR        Z,KBIT    ;Koniec zapisu
          LD        A,C
          RRA                 ;CY:=bit0
          LD        C,A
          JR        C,BIT1    ;Gdy jedynka
          CALL      GZER      ;Generowanie zera
          LD        A,C
          RRA
          JR        C,BIT2
          CALL      GJED      ;Generowanie jedynki
          JR        BIT3
BIT2:     LD        C,A
          CALL      GJEDD     ;Gener. podwojnej jedynki
          DEC       E         ;Na pewno jest E#0
          JR        BIT4
;Generowanie 2 bitow stopu
KBIT:     LD        D,4
KBIT1:    CALL      GZER      ;Generowanie zera
          DEC       D
          JR        NZ,KBIT1
          POP       BC
          POP       DE        ;Odtw. BC,DE
          RET
;.COMMENT%
;GZER - generowanie zera
;Na wyjsciu magnetofonowym wymuszony zostanie
;stan 0 trwajacy 20 probek.
;ZMIENIA: AF,B                          STOS: 1
;%
GZER:     LD        B,ILPR    ;Ilosc probek
          CALL      RESMAG    ;Zerowanie wyjscia
GZE1:     CALL      DEL02     ;Opoznienie
          DJNZ      GZE1
          RET
;.COMMENT%
;GJED - generowanie jedynki
;Na wyjsciu magnet. wymuszony zostaje stan 1
;trwajacy 16 probek i stan 0 trwajacy 4 probki.
;Razem: 20 probek
;Powyzszy ksztalt jedynki ustalono w sposob dos-
;wiadczalny dazac do uzyskania jak najlepszych
;efektow.
;ZMIENIA: AF,B                          STOS: 2
;%
GJED:     LD        B,ILPR-4
GJED1:    LD        A,10H     ;Bit B4 - magnet.(MIK94)
          LD        (KLAW),A
          OUT       (PA),A    ;Dla plytki MIK94
          LD        A,9
          OUT       (CONTR),A ;Dla plytki MIK90
          CALL      GZE1
          CALL      RESMAG    ;Zerow. wyjscia magnet.
          LD        B,4
          JR        GZE1      ;4 probki = 0
;.COMMENT%
;GJEDD - generowanie podwojnej jedynki
;na wyjsciu magnet. wymuszony zostanie stan 1
;trwajacy 2*ILPR-4=36 probek i stan 0 trwajacy
;4 probki.
;ZMIENIA: AF,B                          STOS: 2
;%
GJEDD:    LD        B,2*ILPR-4
          JR        GJED1
;.COMMENT%
;DEL02 - realizacja opoznienia (odleglosc miedzy
;         probkami)
;Czas opoznienia zalezy od komorki MAGSP ustawia-
;nej zleceniem *7.
;%
DEL02:    LD        A,(MAGSP)
DE1:      DEC       A
          JR        NZ,DE1
          RET
;RESMAG - zerowanie wyjscia na magnetofon.
RESMAG:
          XOR       A         ;A=0
          LD        (KLAW),A ;Plytka MIK94
          OUT       (PA),A    ;MIK94
          LD        A,8
          OUT       (CONTR),A ;Plytka MIK90
          RET
;.COMMENT%
;M6 - odczyt z magnetofonu
;*[NAZWA][CR] - odczyt programu o nazwie [NAZWA]
;Jesli nazwa odczytana z magnetofonu jest identy-
;czna jak [NAZWA] deklarowana w zleceniu *G
;to nastepuje wczytanie programu do pamieci
;typu RAM.Jesli nazwy sa rozne to nastapi jedynie
;wyswietlenie nazwy odczytanej z magnetofonu
;bez wpisywania programu do pamieci RAM.
;Powyzsza wlasciwosc umozliwia proste przeszuki-
;wanie zbiorow zapisanych na tasmie magnetofo-
;nowej - wystarczy zadeklarowac falszywa nazwe,
;aby w ciagu ok. 1 sek otrzymac nazwe zbioru
;zapisanego na magnetofonie.
;%
M6:       DEC       C         ;1 Parametr
          CALL      EXPR      ;Pobranie nazwy
          defb        20H
          POP       BC
          LD        B,C       ;B - nazwa deklarowana
;.COMMENT%
;OMAG - procedura systemowa
;Odczyt programu o nazwie deklarowanej w rej. B.
;WEJ: B - nazwa deklarowana
;WYJ:
;1. Bezwarunkowe wyjscie z procedury nastapi  wraz z wcisnieciem klawisza "M"
;2. Wyjscie nastapi rowniez po napotkaniu rekordu EOF o nazwie zgodnej z zadeklarowana. W tym
;   przypadku przewidziano dwa rodzaje wyjsc:
;A. Jesli procedura OMAG wywolywana jest z pro;gramu uzytkownika to nastapi skok do adresu
;wejscia podanego w rekordzie EOF (rozkaz typu JP)
;Na stosie przechowywany jest adr. powrotu do
;programu wywolujacego (uzytkownika). Jesli zatem
;ADR. WEJ. wskazywal bedzie rozkaz "RET" to nast-
;api powrot do programu wywolujacego.
;B. Jesli procedura OMAG wywolywana jest z pro-
;gramu MONITORA (zlecenie *6), to nastapi zalado-
;wanie adresu wejscia deklarowanego w rekordzie
;EOF do licznika rozkazow uzytkownika i powrot
;do programu MONITORA.
;ZMIENIA: AF,DE,HL,C                    STOS: 11
;
;Budowa pojedynczego rekordu:
;MARK,NAZWA,DLUG,ADRES,-SUMN,BLOK DANYCH,-SUMD
;MARK (2 bajty) - wyroznik poczatku
;NAZWA (1 bajt) - nazwa zbioru zapisanego na
;                    magnetofonie.
;DLUG (1 bajt) - dlugosc bloku danych.
;Jesli DLUG=0 to rekord EOF.
;ADRES (2 bajty) - adres ladowania bloku danych
;lub jesli rekord EOF to adres wejscia do
;odczytywanego programu.
;SUMN (1 bajt) - suma kontrolna naglowka.
;<NAZWA,ADRES> (Rozkaz ADD).
;SUMD (1 bajt) - suma kontrolna bloku danych.
;%
OMAG:
          PUSH      BC        ;STOS - nazwa deklarowana
;Poszukiwanie wyroznika "MARK"
RED1:     LD        HL,MARK
RED0:     CALL      RBYT      ;Rej. A - odczyt. bajt
REX:      CP        L         ;Porown. mlodszych bajt.
          JR        NZ,RED0
          CALL      RBYT      ;Pobierz nast. bajt
          CP        H         ;Porow. starsz. bajtow
          JR        NZ,REX
;Znaleziono wyroznik "MARK"
;Odczyt. parametrow: NAZWA,DLUG,ADRES,-SUMN
          LD        D,0       ;Zerowanie sumy kontrol.
          CALL      RBYT      ;Odczyt. nazwy
          LD        E,A       ;E - nazwa z magnetofonu
          RST       LBYTE     ;Wyswietl. nazwy
          defb        25H
          CALL      RBYT      ;Dlug. bloku danych
          LD        B,A       ;B - dlug
          CALL      RBYT
          LD        L,A       ;Mlodsz. bajt adresu
          CALL      RBYT
          LD        H,A       ;Starsz. bajt adresu
          RST       LADR      ;Wysw. adresu
          defb        40H
          CALL      RBYT      ;-SUMN
          JR        NZ,ERRO   ;Blad SUMN (CY=0)
          POP       AF
          PUSH      AF        ;A - nazwa deklarowana
          CP        E         ;Porownanie nazw
          JR        NZ,RED1   ;Nazwy rozne
;Odczyt naglowka bezbledny.   rej.D=0
;Sprawdzenie czy rekord EOF
          LD        A,B       ;DLUG
          OR        A         ;Czy DLUG=0 ?
          JR        Z,REOF    ;DLUG=0 - rekord EOF
;Wyswietlenie symbolu odczytywania "="
          LD        A,ROWN    ;Znak "="
          LD        (BWYS+4),A ;Wyswietlenie "="
;Rekord z blokiem danych.
;Odczytanie bloku danych.
RED2:
          CALL      RBYT      ;Pobierz dana
          LD        (HL),A    ;Wpisanie do pamieci
          INC       HL
          DJNZ      RED2
;Koniec odczytywania bloku danych.
;Sprawdzenie sumy kontrolnej bloku danych.
          CALL      RBYT      ;Pobranie -SUMD
;Kasowanie symbolu odczytywania "="
          LD        A,ZGAS
          LD        (BWYS+4),A ;Wygaszenie symbolu
          SCF                 ;CY=1 - blad SUMD
          JR        NZ,ERRO   ;Blad SUMD (CY=1)
;Blok danych odczytany w sposob bezbledny.
          JR        RED1      ;Czytaj nast. rekord
;Obsluga rekordu EOF
REOF:
ERRO:     POP       BC        ;B - nazwa deklarowana
          JP        NZ,ERRMAG ;Proc. obslug. bledu
;GSTAT=0 - wywolanie z programu MONITORA.
;GSTAT#0 - wywolanie z programu uzytkownika
          LD        A,(GSTAT)
          OR        A
          JR        NZ,MONJES ;Program MONITORA
;Wywolanie z programu uzytkownika
          RST       CLR       ;Wygaszenie wyswietlacza
          defb        80H
          JP        (HL)      ;Skok do prog. uzytkow.
;Obsluga wywolania z progr. monitora
;Wpisanie odczyt. z magnet. adresu wejscia
;do licznika rozkazow uzytkownika.
MONJES:
          LD        (PLOC-1),HL ;adr. PC - uzytkow.
          RET                 ;Powr. do progr. monitora
;.COMMENT%
;RBYT - procedura pomocnicza
;Odczytanie jednego bajtu z magnetofonu.
;Obliczanie sumy kontrolnej w rej. D.
;WEJ: -
;WYJ: A - odczytany bajt
;     D - aktualny stan sumy kontrolnej.
;     D:=D+ODCZYTANY BAJT  (modulo256)
;ZMIENIA: AF,D,C                        STOS: 6
;%
RBYT:     PUSH      HL
          PUSH      DE
          PUSH      BC        ;Ochrona BC,DE,HL
RBTX:     CALL      BSTAR
          JR        RBTX
;BSTAR - oczekiwanie na 2 bity stopu
BSTAR:    LD        C,HIG2+4
BST1:     DEC       C
          JR        Z,RBY     ;Rozpoznano stop bit
          CALL      DEL02     ;Opoznienie
          IN        A,(PA)
          AND       80H       ;Wyizolow. bitu B7
          JR        Z,BST1    ;Odliczanie
          RET                 ;Nie stop bit
;RBY - odczytanie jednego bajtu
RBY:      LD        L,80H
          LD        E,0
          CALL      LICZ      ;Oczek. na start bit
          INC       E         ;E#0
          CALL      LICZ      ;Pobranie jedynki
          CP        HIG1
          RET       NC
          CP        LOW1
          RET       C
;LOW1=< A < HIG1 - rozpoznano start bit
          DEC       E         ;E=0
RB1:      CALL      LICZ      ;Pobranie probek
          CP        HIG1
          JR        NC,RB2    ;A>=HIG1
          CP        LOW1
          RET       C
;LOW1=< A <HIG1 - pojedyncze zero (1*0) lub
;                     pojedyncza jedynka (1*1)
          LD        A,E
          CPL
          LD        E,A
          CALL      LICZ      ;Pobranie probek
          CP        HIG1
          RET       NC
          CP        LOW1
          RET       C
;LOW1=< A < HIG1 - pojedyncza jedynka (1*1) lub
;                      pojedyncze zero (1*0)
;1*0 i 1*1 to odczytany bit = 1
;1*1 i 1*0 to odczytany bit = 0
RB3:      LD        A,E
          RRA                 ;Ustawienie CY
          LD        A,L
          RRA
          LD        L,A       ;Zapam. pobr. bitu
          JR        C,KBYT    ;Pobr. wszystkie bity
          LD        A,E
          CPL
          LD        E,A
          JR        RB1
RB2:      CP        HIG2
          RET       NC
          CP        LOW2
          RET       C
;LOW2=< A <HIG2 - podwojne zero (2*0) lub
;                     podwojna jedynka (2*1).
;2*0 to odczytany bit =0
;2*1 to odczytany bit =1
          JR        RB3
;Koniec procesu odczytywania pojedynczego bajtu
KBYT:
          POP       HL        ;Kasow. powr. do BSTAR
          POP       BC
          POP       DE
          POP       HL        ;Odtworzenie BC,DE,HL
;Obliczanie sumy kontrolnej
          LD        C,A       ;Ochrona odczyt. bajtu
          ADD       A,D       ;modulo256
          LD        D,A       ;D - suma kontrolna
          OR        A         ;CY=0
          LD        A,C       ;Odtw. odczyt. bajtu
          RET
;.COMMENT%
;LICZ - procedura pomocnicza.
;Zbieranie probek dopoty, dopoki nie napotkane
;zostana 3 kolejne probki przeciwne.
;WEJ: E#0 - zliczanie jedynek
;     E=0 - zliczanie zer
;     C -   ilosc probek juz zliczonych
;WYJ: A - probki pobrane
;     C - probki przeciwne
;ZMIENIA: AF,C,D                        STOS: 1
;%
LICZ:     LD        B,0
LICZ1:    CALL      DEL02     ;Opoznienie
          INC       C         ;Licznik probek
          LD        A,E
          OR        A
          IN        A,(PA)
LIX:      JR        Z,LI0     ;Probki 0
          CPL                 ;Probki 1
LI0:      AND       80H       ;Wyizolowanie bit7
          JR        Z,LICZ1
          LD        D,3       ;Max. 3 probki przeciwne
LI1:      INC       B         ;Licznik probek przeciw.
          DEC       D
          LD        A,C       ;A - probki pobrane
          LD        C,B       ;C - probki przeciwne
          RET       Z         ;Wroc gdy D=0
          LD        C,A
          CALL      DEL02
          LD        A,E
          OR        A
          IN        A,(PA)
          JR        Z,LI2     ;Probki 0
          CPL                 ;Probki 1
LI2:      AND       80H
          JR        NZ,LI1
          INC       C         ;Weryfikacja przeklamania
          JR        LICZ

 ;         ORG       0FF8DH
;.COMMENT%
;Obszar pamieci RAM angazowany przez program ;monitora systemu CA80.
;Obszar <FF97,FFD1> jest inicjowany po ;wlaczeniu zasilania !
;Obszar <FFC1,FFCC> jest inicjowany wraz ;z wcisnieciem klawisza "M".
; 0800:0FFF

;        TITLE        CA80 MONITOR V3.1
;        SUBTTL Copyright (C)1989"MIK" Stanislaw Gardynik 05-090 Raszyn
;Sprawdzono dn. 6.06.1989
;.COMMENT%
;*******************************************
;***           CA80 MONITOR V3.1         ***
;***           =================         ***
;*** Powyzszy monitor jest rozszerzeniem ***
;*** monitora podstawowego (2KB) wylisto-***
;*** wanego w MIK08 i opisanego w MIK05  ***
;*** Dodatkowe zlecenia:                 ***
;*** *80 - wejscie do EPROM uzytkownika  ***
;***       (skok do adresu 4020H)        ***
;*** *81 - programator pamieci EPROM     ***
;***       2716,2732,2732A,2764,27128    ***
;*** *82 - kalkulator czterodzialaniowy  ***
;*** *83 - przegladanie i modyfikacja    ***
;***       pamieci z suma kontrolna      ***
;***    Powyzszy monitor wpisujemy do    ***
;***    EPROM typu 2732                  ***
;*******************************************

;Adresy portu uzytkownika   ukladu 8255
PA2:         EQU        0E0H
PB2:         EQU        0E1H
PC2:         EQU        0E2H
CONTR2:      EQU        0E3H
EPR:         EQU        0FFE6H ;MIK05 pkt 5.0
;        ORG        0800H
;Zobacz MIK05 str.148
STAR2:
        JP        START2        ;Zlecenia dodatkowe    
        JP        0FFFFH        ;RTS
        JP        0FFFFH        ;Emulator
;START2 - procedura rozejscia do zlecen uzytkownika. Porownaj ze START w MIK05A pkt 8.1
;WEJ: SP - wskazuje etykiete START
;     C=2 - dla potrzeb procedury EXPR
START2:
        LD        A,0C9H        ;Kod rozkazu RET
        LD        (0FFFFH),A ;Wpisanie RET
        CALL      TI        ;Druga cyfra zlecenia
        defb       17H        ;Pierwsza cyfra=8
        CP        LCT1        ;Czy zlecenie legalne
        JP        P,ERROR2        ;Nielegalne
;Wyliczenie adresu pod ktorym przechowywany
;jest adres procedury obslugujacej zlecenie
        LD        HL,CTBL1 ;Adres tablicy zlecen
        LD        E,A        ;Numer zlecenia
        LD        D,0
        ADD       HL,DE
        ADD       HL,DE        ;HL=HL+2*DE
;Pobranie adresu procedury
        LD        E,(HL)        ;Mlodszy bajt
        INC       HL
        LD        D,(HL)        ;Starszy bajt
        EX        DE,HL
        JP        (HL)        ;Pseudo CALL do zlec.
;Tablica rozejsc do zlecen 80 do 8F
CTBL1:
        defw        WEJUZ ; 0FF3H        ;*80-Wejscie do EPROM uzytkownika /4020/
        defw        PEPROM        ;*81-Programator pamieci EPROM
        defw        KAL        ;*82-Kalkulator czterodzialaniowy
        defw        M83        ;*83-Przegl. pamieci z suma kontrolna
        defw        CZEST      ;*84-Czestosciomierz/czasomierz
        defw        M85 ; 1D42H; M85        ;*85-Przegladanie portow we/wy
        defw        M86 ; 1DBCH; M86        ;*86-Porownywanie obszarow pamieci
        defw        M87 ; 1DECH; M87        ;*87-Kasowanie rozkazu EI w EXIT/FF99
        defw        CA88P ; 1000H; CA88P        ;*88-CA88 MONITOR
        defw        WEJU11 ;*89-C930 MONITOR od 8001 = AA to skok do 8002
        defw        0FFFFH       ;*8A-rezerwa
        defw        0FFFFH       ;*8B-rezerwa
        defw        0FFFFH       ;*8C-rezerwa
        defw        0FFFFH       ;*8D-rezerwa
        defw        ODCZYT_8 ; 1DF5H;*8E-obsluga transmisji szeregowej ZX Spectrum - CA80
        defw        0FFFFH        ;*8F-zlecenie *G dla RAM typu 2*MIK96
LCT1:   EQU        ($-CTBL1)/2
;.COMMENT%
;**********************************************
;**********************************************
;*                MIK86                       *
;*    PROGRAMATOR PAMIECI EPROM TYPU:         *
;*    2716,2732,2732A,2764,27128              *
;**********************************************
;**********************************************
;Program glowny
PEPROM:
        LD        SP,TOS        ;Ustawienie stosu
        LD        A,VERYF        ;PB=wejscie
        OUT       (CONTR2),A ;PA,PC-wyjscie
        CALL      ROZP        ;Rozpoznanie pamieci
START3:
        LD        A,VERYF        ;PB-wejscie
        OUT        (CONTR2),A ;PA,PC-wyjscie
        LD        A,VPPR        ;Zerowanie Vpp
        OUT        (PC2),A
        CALL        NAGL        ;Wyswietlenie naglowka
        CALL        TI        ;Zlecenie
        defb        17H
        SUB        0AH
        JP        C,ERROR2
        CP        LTZLEC        ;Dlugosc tablicy
        JP        P,ERROR2
        LD        E,A        ;Zlecenie legalne
        LD        D,0
        RST        CLR
        defb        70H        ;Kasowanie komunikatu
        LD        BC,START3 ;Adres powrotu
        PUSH        BC
        LD        C,2        ;Dla EXPR
        LD        HL,TZLEC
        ADD        HL,DE
        ADD        HL,DE        ;HL=HL+2*DE
;Pobranie adresu zlecenia z tablicy TZLEC
        LD        A,(HL)
        INC        HL
        LD        H,(HL)
        LD        L,A
        JP        (HL)        ;Wejscie do zlecenia
;Tablica rozejsc do zlecen
TZLEC:
        defw        ZA
        defw        ZB        ;Trans. z EPROM do RAM
        defw        ZC        ;Porownanie EPROM z RAM
        defw        ZD        ;Inna pamiec
        defw        ZE        ;Programowanie
LTZLEC:        EQU        ($-TZLEC)/2
;
;*A[=] - Sprawdzenie czy cala pamiec czysta
;*A[ADR1][.][ADR2][=] - Czy fragment czysty
;
ZA:
        CALL        TI        ;Pierwszy znak
        defb        40H
        JP        C,ROWN1        ;Klawisz '='
        CALL        PARA1
        JP        C,ERROR1 ;GDY '='
        PUSH        HL        ;ADR1
        CALL        PARAM1        ;ADR2
        JP        NC,ERROR1 ;GDY '.'
        EX        DE,HL        ;DE=ADR2
        POP        HL        ;ADR1
        LD        C,E
        LD        B,D
        CALL        BLAD        ;ERROR1 gdy BC=FFFF
ZA1:
        CALL        ODCZYT        ;Ustawienie na odczyt
        LD        C,L
        LD        B,H
        CALL        EPROM        ;Ustawienie ADRESU
        LD        C,0FFH
ZA2:        IN        A,(PB2)
        CP        C
        CALL        NZ,WYSW1        ;Wyswietl
        CALL        HILO
        JP        NC,ZA1
        RET
WYSW1:
        RST        LADR        ;Adres EPROM
        defb        43H
        IN        A,(PB2)        ;Zawartosc EPROM
        RST        LBYTE
        defb        20H
        CALL        CI
        RET        C        ;GDY '='
        JP        ERROR1        ;GDY INNY NIZ '='
;Sprawdzenie czy cala pamiec czysta
ROWN1:
        LD        A,(EPR)        ;Nr. EPROM
        LD        E,A
        LD        D,0
        LD        HL,TOGR        ;Tablica ograniczen
        ADD        HL,DE
        ADD        HL,DE
;Pobranie gornego ograniczenia
        LD        E,(HL)
        INC        HL
        LD        D,(HL)
        DEC        DE        ;Gorne ograniczenie
        LD        HL,0        ;Od pocz pamieci
        JP        ZA1
;Tablica gornego ograniczenia dla EPROM
TOGR:
        defw        800H         ;2 KB
        defw        1000H        ;4 KB dla 2732
        defw        1000H        ;4 KB dla 2732A
        defw        2000H        ;8 kb dla 2764
        defw        4000H        ;16 KB dla 27128
;*B[ADR1][.][ADR2][.][ADR3] - trans. EPROM do RAM
;[ADR1][ADR2] - adresy w EPROM , [ADR3]       - adres w RAM
ZB:
        INC        C        ;C=3
        CALL       EXPR        ;Pobranie 3 parametrow
        defb        40H
        POP        BC        ;ADR3
        POP        DE        ;ADR2
        POP        HL        ;ADR1
        CALL       BLAD        ;ERROR1 gdy BC=FFFF
        CALL       ODCZYT        ;Ust. EPROM na odczy

ZB1:    CALL   EPROM1        ;Ustawienie adresu
        IN        A,(PB2)        ;Odczytanie zaw. EPROM
        LD        (BC),A        ;Wpisanie do RAM
        INC        BC
        CALL        HILO
        JR        NC,ZB1        ;Gdy nie koniec
        RET
;Dopasowanie parametrow wej. dla proc. EPROM
EPROM1:
        PUSH       BC
        EX        (SP),HL
        POP        BC
        CALL       EPROM        ;Ustawienie adresu
        PUSH       BC
        EX        (SP),HL
        POP        BC
        RET
;BLAD - Error gdy BC=0FFFFH
BLAD:
        LD        A,C
        CP        0FFH
        RET       NZ
        CP        B
        RET       NZ
        JP        ERROR1
;
;*C[ADR1][.][ADR2][.][ADR3][=] - Porownanie EPROM z RAM
;
ZC:
        INC        C        ;C=3
        CALL       EXPR    ;Pobranie parametrow
        defb        40H
        POP        BC        ;ADR3
        POP        DE        ;ADR2
        POP        HL        ;ADR1
        CALL        BLAD        ;ERROR1 gdy BC=FFFF
        CALL        ODCZYT        ;Ustawienie na odczyt

ZC1:    
        CALL        EPROM1        ;Ustawienie adresu w EPROM
        PUSH        HL        ;Ochrona HL
        LD        A,(BC)        ;Odczytanie RAM
        LD        L,A
        IN        A,(PB2)        ;Odczytanie EPROM
        CP        L        ;Porownanie
        POP       HL
        CALL      NZ,WYSWX ;Wyswietlenie bledu
        INC       BC
        CALL      HILO
        JR        NC,ZC1        ;Gdy nie koniec
        RET
WYSWX:
        PUSH        BC
        EX         (SP),HL
        POP        BC        ;Zamiana BC z HL
        CALL       WYSWC
        PUSH       BC        ;Odtworzenie BC i HL
        EX         (SP),HL
        POP        BC
        RET
;WYSWC - Wyswietlenie bledu
;WE: A -dana z EPROM, BC -adres w EPROM,(HL) -dana z RAM,  HL  -adres w RAM
WYSWC:
        PUSH       AF        ;Ochrona AF
        PUSH       BC        ;Ochrona BC
        RST        LBYTE        ;Wysw. zawarttosci EPROM
        defb        20H
        RST        CLR
        defb        12H
        POP        BC        ;Odtworzenie BC
        PUSH       HL
        LD         L,C
        LD         H,B
        PUSH       BC        ;Ochrona BC
        RST        LADR        ;ADRES w EPROM
        defb        43H
        POP        BC        ;Odtworzenie BC
        POP        HL
        CALL       CI        ;Pobranie znaku
        JR         NC,WC1        ;GDY NIE '='
        PUSH       BC        ;Ochrona BC
        RST        LADR        ;Adres w RAM
        defb        43H
        LD         A,(HL)        ;Pobranie danej
        RST        LBYTE        ;Dana z RAM
        defb        20H
        POP        BC        ;Odtworzenie BC
        CALL       CI
        JR         NC,WC1        ;NIE '='
        POP        AF
        JP         WYSWC
WC1:
        JP        NZ,ERROR1 ;NIE '.'
        POP        AF
        RET
;
;*E[ADR1][.][ADR2][.][ADR3][=] - Programowanie
;[ADR1][ADR2] - adresy w RAM, [ADR3] - adres w EPROM
ZE:
        INC        C        ;C=3
        CALL       EXPR        ;Pobranie 3 parametrow
        defb        40H
        POP        BC        ;ADR3
        POP        DE        ;ADR2
        POP        HL        ;ADR1
        CALL       BLAD        ;ERROR1 gdy BC=FFFF
        PUSH       HL        ;Ochrona HL
        LD         HL,KO2P        ;-Pro-
        PUSH       BC        ;Ochrona BC
        CALL       PRINT        ;Wysw. -Pro-
        defb        50H
        POP        BC        ;Odtworzenie BC
        LD         HL,POWR ;Adres powrotu
        EX        (SP),HL        ;Odtworzenie HL
        LD         A,(EPR)        ;Nr. EPROM
        INC        A
        DEC        A
        JP        Z,P2716
        DEC        A
        JP        Z,P2732
        DEC        A
        JP        Z,P2732A
        DEC        A
        JP        Z,P2764
        DEC        A
        JP        Z,P27128
        JP        ERROR1
 POWR:
        RET        Z        ;Poprawne
        CALL       WYSWC
        JP        ERROR1         ;Wyjscie z bledem
 KO2P:
        defb        40H,73H,50H,5CH,40H,0FFH ; "-Pro-"
 ZD:
        CALL        CI
        JP        C,PEPROM        ;Inny EPROM
        JP        ERROR1
;
;******** PROCEDURY POMOCNICZE ************
;ROZP - Rozpoznanie czy pamiec legalna - procedura czeka na wcisniecie legalnego kodu
;pamieci eprom.
;WEJ: Wcisniecie legalnego kodu EPROM - Legalne: 2716,2732,2732A,2764,27128
;WYJ: Zapamietanie nr. EPROM w EPR/FFE6
;0-2716,1-2732,2-2732A,3-2764,4-27128
 ROZP:
        RST        CLR
        defb        80H
        LD         HL,KO1P        ;"PA"
        CALL       PRINT
        defb        26H
        LD         BC,0
        CALL       PARAM        ;Pobranie nazwy EPROM
        defb        40H
ROZP1:
        PUSH       HL        ;Ochrona nazwy
        LD         HL,TEPR        ;Tablica legalnych EPROM
        ADD        HL,BC
        ADD        HL,BC
;Pobranie nazwy EPROM z TEPR
        LD        E,(HL)
        INC       HL
        LD        D,(HL)
        POP       HL
        PUSH      HL        ;Nazwa pobrana
        OR        A
        SBC       HL,DE        ;Porownanie
        POP       HL
        LD        A,C        ;Nr. EPROM
        LD        (EPR),A        ;Ochrona numeru EPROM
        RET       Z        ;Gdy rozpoznano
        INC       C        ;Nastepny EPROM
        CP        LTEPR        ;Dlugosc tablicy TEPR
        JP        NC,ROZP        ;Falszywa nazwa
        JP        ROZP1
;Tepr - Tablica epromow legalnych
TEPR:
        defw        2716H
        defw        2732H
        defw        732AH
        defw        2764H
        defw        7128H
LTEPR:    EQU        ($-TEPR)/2
KO1P:
        defb        73H,77H,0FFH        ;"PA"
;
;NAGL - Wyswietlenie naglowka
;WEJ: (EPR)/FFE6 - numer pamieci EPROM - 0-2716,1-2732,2-2732A,3-2764,4-27128
;WYJ: Wyswietlenie nazwy EPROM
NAGL:
        RST        CLR
        defb        80H
        LD         A,(EPR)        ;Nr. pamieci
        LD         E,A
        LD         D,0
        CP         2        ;Czy 2732A
        JR         Z,NAG1
        CP         4        ;Czy 27128
        JR         NZ,NAG2        ;Inny niz 27128,32A
NAG1:   
        LD         C,2
        CALL       CO        ;Wyswietlenie cyfry 2
        defb        14H
NAG2:
        LD         HL,TEPR        ;Tabl. legalnych EPROM
        ADD        HL,DE
        ADD        HL,DE
;Pobranie legalnej nazwy EPROM do HL
        LD        A,(HL)
        INC       HL
        LD        H,(HL)
        LD        L,A
        RST       LADR        ;Wyswietlenie nazwy
        defb       40H
        RET
ERROR1:
        LD         SP,TOS
        RST        CLR
        defb        80H
        LD         HL,KO3        ;Error
        CALL       PRINT
        defb        50H
        LD         B,10
ERR1:   
        CALL        DELAY
        DJNZ        ERR1
        JP        START3
;Komunikat Error
KO3:
        defb        79H,50H,50H,5CH,50H,0FFH; "ERROR"
;Opoznienie 50 mS
DELAY:
        LD        A,25 ; = 19H
        LD        (TIME),A
DEL:    
        LD        A,(TIME)
        OR        A
        JP        NZ,DEL
        RET
;********************************************
;**** PROCEDURY PROGRAMOWANIA EPROMOW *******
;********************************************
;**************** 2716 **********************
;Polaczone styki 2-6,3-7,5-8
;WE: HL - Adres poczatku bloku RAM
;    DE - Adres konca bloku RAM
;    BC - Adres poczatku pamieci EPROM
;WY: Z=0 - BLAD !
;    M(HL) - Dana do zaprogramowania
;    A     - Dana odczytana z pamieci EPROM
;    Z=1   - Poprawne zakonczenie
;zalaczanie/wylaczanie sygnalow programatora
VPPS:       EQU      00111000B        ;Vpp=25V
VPPR:       EQU      00000100B        ;Vpp=0V
OES:        EQU      00000000B        ;OE='HIGH' PC1
OER:        EQU      00000010B        ;OE='LOW'
PGMS:       EQU      00000000B        ;PGM='HIGH' PC0
PGMR:       EQU      00000001B        ;PGM='LOW'
;Slowa sterujace ukladem 8255 (MCY 7855)
PROGR:      EQU        80H        ;PA,PB,PC - wyjscia
VERYF:      EQU        82H        ;PB=WE, PA,PC=WY
;
P2716:   LD        A,PROGR        ;*0
        OUT        (CONTR2),A ;PA,PB,PC - wyjscia
        LD        A,VPPS+OES+PGMR ;*1
        OUT        (PC2),A        ;Vpp=25V,PGM='LOW'
        CALL        EPROM        ;*2 Ustaw. adresu EPROM
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
        LD        A,VPPS+OES+PGMS ;*3
        OUT        (PC2),A        ;PGM='HIGH'
        CALL        DELAY        ;50 mS
        LD        A,VPPS+OES+PGMR ;*4
        OUT        (PC2),A        ;PGM='LOW'
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
;Weryfikacja zapisanego bajtu
        LD        A,VERYF        ;*5
        OUT        (CONTR2),A ;PB - wejscie
        LD        A,VPPS+OER+PGMR ;*6
        OUT        (PC2),A        ;OE='LOW'
        CALL        EPROM        ;*7 Ustawienie adresu
        IN        A,(PB2)
        CP        (HL)        ;Sprawdzenie poprawnosci
        PUSH        AF
        LD        A,VPPR+OES+PGMR ;*8
        OUT        (PC2),A        ;PGM=0V
        POP        AF
        RET        NZ        ;Z=0 wyjscie z bledem
;Przygotowanie nastepnego bajtu
        INC        BC        ;Zwiekszenie EPROM
        CALL       HILO        ;Kolejny bajt
        JP        NC,P2716
        XOR        A        ;Z=1
        RET                ;Wyjscie poprawne
;
;**************** 2732 *************************
;Polaczone styki 2-7,3-8,4-6
;WE,WY - jak dla 2716
;
CES:        EQU        00000000B        ;CE='HIGH'
CER:        EQU        00000010B        ;CE='LOW'
;
P2732:
        LD        A,PROGR        ;*0
        OUT        (CONTR2),A ;PA,PB,PC - wyjscia
        LD        A,VPPR+CES ;*1
        OUT        (PC2),A        ;VPP=0 CE='HIGH'
        CALL        EPROM        ;*2 Ustawienie adresu
        LD        A,VPPS+CES ;*3
        OUT        (PC2),A        ;VPP=25V
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
        LD        A,VPPS+CER ;*4
        OUT        (PC2),A        ;CE='LOW'
        CALL        DELAY        ;50 mS
        LD        A,VPPS+CES ;*5
        OUT        (PC2),A        ;CE='HIGH'
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
        LD        A,VPPR+CES ;*6
        OUT        (PC2),A        ;VPP=0V
        EX        (SP),HL
        EX        (SP),HL
;Weryfikacja zapisanego bajtu
        LD        A,VERYF        ;*7
        OUT        (CONTR2),A
        LD        A,VPPR+CER ;*8
        OUT        (PC2),A        ;CE='LOW'
        CALL        EPROM        ;*9 Ustawienie adresu
        IN        A,(PB2)
        CP        (HL)        ;Sprawdzenie poprawnosci
        PUSH        AF        ;Ochrona AF
        LD        A,VPPR+CES ;*10
        OUT        (PC2),A        ;CE='HIGH'
        POP        AF
        RET        NZ        ;Z=0 - wyjscie z bledem
;Przygotowanie nastepnego bajtu
        INC        BC        ;Zwiekszenie EPROM
        CALL        HILO
        JP        NC,P2732
        XOR        A        ;Z=1
        RET                ;powrot poprawny
;
;****************** 2732A ***********************
;Polaczone styki 2-7,3-8,4-6
;WE,WY - jak dla 2716
;
VPP21:        EQU        00101000B ;Vpp=21V  dla 2732A, 2764, 27128
P2732A:
        LD        A,PROGR        ;*0
        OUT        (CONTR2),A ;PA,PB,PC - Wyjscia
        LD        A,VPPR+CES ;*1
        OUT        (PC2),A        ;VPP=0V  CE='HIGH'
        CALL        EPROM        ;*2 Ustawienie adresu
        LD        A,VPP21+CES ;*3
        OUT        (PC2),A        ;vpp=21V
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
        LD        A,VPP21+CER ;*4
        OUT        (PC2),A        ;CE='LOW'
        CALL        DELAY        ;50 mS
        LD        A,VPP21+CES ;*5
        OUT        (PC2),A        ;CE='HIGH'
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
        LD        A,VPPR+CES ;*6
        OUT        (PC2),A        ;VPP=0V
        EX        (SP),HL
        EX        (SP),HL
;Weryfikacja zapisanego bajtu
        LD        A,VERYF        ;*7
        OUT        (CONTR2),A ;PB=Wejscie
        LD        A,VPPR+CER ;*8
        OUT        (PC2),A        ;CE=LOW
        CALL        EPROM        ;*9 Ustawienie adresu
        IN        A,(PB2)
        CP        (HL)        ;Spr. poprawnosci
        PUSH        AF
        LD        A,VPPR+CES ;*10
        OUT        (PC2),A        ;CE='HIGH'
        POP        AF
        RET        NZ        ;Z=0 Wyjscie z bledem
;Przygotowanie nastepnego bajtu
        INC        BC        ;Zwiekszenie EPROM
        CALL        HILO
        JP        NC,P2732A
        XOR        A        ;Z=1
        RET                ;Powrot poprawny
;
;************** 2764,27128 ******************
;Polaczone styki 1-8,3-7,4-6
;WE,WY - jak dla 2716
;
P2764:
P27128:
        LD        A,PROGR        ;*0
        OUT        (CONTR2),A ;PA,PB,PC-wyjscia
        LD        A,VPPR+PGMS+OES ;*1
        OUT        (PC2),A        ;VPP=0  PGM,OE='HIGH'
        CALL        EPROM        ;*2 Ustawienie adresu
        LD        A,VPP21+PGMS+OES ;*3
        OUT        (PC2),A        ;VPP=21V
        EX        (SP),HL
        EX        (SP),HL        ;Opoznienie
        LD        A,VPP21+PGMR+OES ;*4
        OUT        (PC2),A        ;PGM='LOW'
        CALL        DELAY        ;50mS
        LD        A,VPP21+PGMS+OES ;*5
        OUT        (PC2),A        ;PGM='HIGH'
        EX        (SP),HL
        EX        (SP),HL
        LD        A,VPPR+PGMS+OES ;*6
        OUT        (PC2),A        ;VPP=0V
;Weryfikacja zapisanego bajtu
        LD        A,VERYF ;*7
        OUT        (CONTR2),A ;PB=wejscie
        LD        A,VPP21+PGMS+OER ;*8
        OUT        (PC2),A        ;VPP=21V,OE='LOW',
        CALL        EPROM        ;*9 Ustawienie adresu
        IN        A,(PB2)
        CP        (HL)        ;Spr. poprawnosci
        PUSH        AF        ;Ochrona AF
        LD        A,VPPR+PGMS+OES ;*10
        OUT        (PC2),A        ;VPP=0V,PGM,OE='HIGH'
        POP        AF
        RET        NZ        ;Z=0 Wyjscie z bledem
;Przygotowanie nastepnego bajtu
        INC        BC        ;Zwiekszenie EPROM
        CALL        HILO
        JP        NC,P2764
        XOR        A
        RET
;Procedura ustawiania adresu i danych
;WE: BC - adres pamieci EPROM
;    (HL) - dana do zaprogramowania
SETB6:        EQU        00001100B ;PC6=1, zmiana bo zastosow. inwerter
RESB6:        EQU        00001101B ;PC6=0, zmiana j.w.
SETB7:        EQU        00001111B ;PC7=1
RESB7:        EQU        00001110B ;PC7=0
;
EPROM:
        PUSH        BC
        LD        A,SETB6
        OUT        (CONTR2),A
        LD        A,RESB6
        OUT        (CONTR2),A
        LD        A,C        ;Ustaw. adr. A0-A7
        OUT        (PA2),A
        LD        A,B
        AND        00111111B ;MAX 16 KB
        LD        B,A
        INC        B
EPRO1:        DEC        B
        JR        Z,EPRO2
        LD        A,SETB7
        OUT        (CONTR2),A
        LD        A,RESB7
        OUT        (CONTR2),A
        JR        EPRO1
EPRO2:        LD        A,(HL)        ;USTAWIENIE DANEJ
        OUT        (PB2),A
        POP        BC        ;ODTWORZENIE BC
        RET
  defb 0FFH
  defb 0FFH ; celem wyrownania, bo zamienilem rozk. JP na JR
;Ustawienie pamieci EPROM w stan odczytu
;WEJ: (EPR) - numer pamieci EPROM
;0-2716,1-2732,2-2732A,3-2764,4-27128
;
VPP5:        EQU        00100000B        ;VPP=5V
ODCZYT:
        LD        A,(EPR)
        INC        A
        DEC        A
        JR        Z,P16
        DEC        A
        JR        Z,P32
        DEC        A
        JR        Z,P32
P64:
        LD        A,VPP5+PGMS+OER
        OUT        (PC2),A
        RET
P32:
        LD        A,VPPR+CER
        OUT        (PC2),A
        RET
P16:
        LD        A,VPP5+OER+PGMR
        OUT        (PC2),A
        RET
;******************************************
;*** #82 - KALKULATOR CZTERODZIALANIOWY ***
;******************************************
;Klawisze funkcyjne:
PLUS:        EQU        0FH
MINUS:       EQU        0EH
DZIEL:       EQU        0DH
RAZY:        EQU        0CH
ROWN_K:      EQU        12H
KROP_K:      EQU        11H
CES1:        EQU        10H        ;Klaw. G=CE
;BWYS:        EQU        0FFF7H        ;Bufor wyswietlacza
;********* PROGRAM GLOWNY *******************
;
KAL:    CALL        RES_K        ;wysw. 0 na wyswietlacz
        LD        HL,BUFX
        CALL        CLRBUF        ;kasowanie BUFX
        CALL        POBR        ;Pobranie cyfr do BUFX
        PUSH        AF
        LD        A,(BUFX+1) ;Polozenie przecinka
        OR        A
        JR        NZ,KA1
        INC        A
        LD        (BUFX+1),A
KA1:       
        POP        AF
        JR        C,KAL        ;Bylo CE

KAL1:       
         CALL        CI        ;Pobranie znaku
        CALL        TEST        ;Czy klaw. funkcyjny
        JR        C,KAL        ;Bylo CE
        JR        Z,KAL1        ;Byl klaw. funkcyjny
        CP        KROP_K
        JR        Z,KAL3        ;Wcisnieto kropke
        CP        0AH        ;Czy cyfra 0-9
        JR        NC,KAL1        ;Znak nielegalny
;Inicjacja bufora BUFY
KAL3:       
        LD        HL,BUFY
        CALL        CLRBUF        ;Zerowanie bufora
        CALL        POBRAN        ;Pobranie cyfr
        PUSH        AF
        LD        A,(BUFY+1)
        OR        A
        JR        NZ,KA2
        INC        A
        LD        (BUFY+1),A
KA2:        
        POP        AF
        JR        NC,KAL2 ;Gdy klawisz funkcyjny
;Wcisnieto klawisz CE
        LD        HL,BUFX
        CALL        WYSW1_K        ;Wyswietlenie BUFX
        JR        KAL1
KAL2:   
        CALL        XOPY
        LD        HL,BUFX
        CALL        BUF8        ;Sprow. do BUF 8 cyfr.
        JR        C,KAL4        ;Bufor nieprzepelniony
KAL6:       
        LD        HL,BUFX
        LD        A,(HL)
        CP        9
        JR        C,KAL5
        CALL        PRAWO
        JR        KAL6
KAL5:  
        LD        HL,BUFX
        CALL        WYSW1_K
        LD        A,(BWYS)
        OR        80H
        LD        (BWYS),A ;Dobicie kropki
KAL7:
        CALL        CI        ;Czekanie na CE
        CP        CES1
        JR        NZ,KAL7
        JR        KAL
KAL4:
        LD        HL,BUFX
        CALL        WYSW1_K        ;Wyswietlenie BUFX
        JR        KAL1
;
;************* PROCEDURY SYSTEMOE ***********
;
;BUF8 - sprowadzenie do bufora 8 bitowego
;WE: HL=BUF
;WY: CY=0 przepelnienie bufora
BUF8:
        LD        A,(HL)        ;ilosc cyfr w buforze
        CP        9
        RET        C        ;brak przepelnienia
        INC        HL
        LD        A,(HL)
        CP        2
        CCF
        RET        NC        ;Przepelnienie
        DEC        HL
        PUSH       HL
        CALL       PRAWO
        POP        HL
        JR        BUF8
;LZER - likwidacja nic nie znaczacych zer
;WE: HL=BUF
LZER:
        INC        HL
        LD        A,(HL)
        CP        2
        RET        C        ;brak zer
        INC        HL
        LD        A,(HL)
        AND        0FH
        RET        NZ        ;Brak zer
        DEC        HL
        DEC        HL
        PUSH        HL
        CALL        PRAWO
        POP        HL
        JR        LZER
;FORM - formowanie bufora dla dodawania
;
FORM:
        LD        A,(BUFX+1)
        OR        A
        JR        NZ,FOR1
        INC        A
FOR1:
        LD        B,A
        LD        A,(BUFY+1)
        OR        A
        JR        NZ,FOR2
        INC        A
FOR2:
        CP        B
        RET         Z
        JR        C,FOR3
        SUB        B
        LD        B,A
        LD        HL,BUFX
        CALL        PRZES
        RET
FOR3:
        LD        C,A
        LD        A,B
        SUB        C
        LD        B,A
        LD        HL,BUFY
        CALL        PRZES
        RET
;PRZES - przesun w lewo wstawiajac zera
;WE: B - ilosc przesuniec
;    HL - adres bufora
PRZES:
        INC        HL
        LD        A,(HL)        ;Ilosc cyfr po przec.
        OR        A
        DEC        HL        ;Odtworzenie HL
        JR        NZ,PS1
        INC        HL
        INC        (HL)
        DEC        HL
PS1:        LD        C,0        ;cyfra do wstawienia
        PUSH        BC
        PUSH        HL
        CALL        PLEW
        POP        HL
        POP        BC
        DJNZ        PRZES
        RET
;PLEW - przesuniecie bufora w lewo o 1
;C30  - cyfra do wstawienia
;HL   - adres bufora
PLEW:
        LD        A,C
        RLCA
        RLCA
        RLCA
        RLCA                ;na starsze bity
        LD        C,A
        INC        (HL)        ;ilosc cyfr w buforze
        INC        HL
        LD        A,(HL)
        OR        A
        JR        Z,PL9
        INC        (HL)
PL9:
        LD        D,8        ;dlugosc bufora
PL10:
        INC        HL
        LD        B,4
PL2:
        LD        A,C
        RLA
        LD        C,A
        LD        A,(HL)
        RLA
        LD        (HL),A
        DJNZ        PL2
        LD        A,C
        RLA
        RLA
        RLA
        RLA
        RLA
        LD        C,A
        DEC        D
        JR        NZ,PL10
        RET
;PRAWO - przesuniecie w prawo o 1
;WE: HL - adres bufora
PRAWO:
        DEC        (HL)        ;ilosc cyfr w buforze
        INC        HL
        LD        A,(HL)
        OR        A
        JR        Z,PR3
        DEC        (HL)
PR3:
        LD        BC,8
        ADD        HL,BC        ;HL-koniec bufora
        LD        D,8        ;Dlugosc bufora
        LD        C,0
PR1:
        LD        B,4        ;licznik przesuniec
PR2:
        LD        A,C
        RRA
        LD        C,A
        LD        A,(HL)
        RRA
        LD        (HL),A
        DJNZ        PR2
        LD        A,C
        RRA
        RRA
        RRA
        RRA
        RRA
        LD        C,A
        DEC        HL
        DEC        D
        JR        NZ,PR1
        RET
;CLRBUF - zerowanie bufora
;WE: HL=BUF
CLRBUF:
        PUSH        AF
        PUSH        HL
        LD        B,10
        XOR        A
CR1:        LD        (HL),A
        INC        HL
        DJNZ        CR1
        POP        HL
        POP        AF
        RET
;RES - zerowanie wyswietlacza
 RES_K:
        PUSH        AF
        RST        CLR
        defb        80H
        LD        C,0
        CALL        CO
        defb        80H
        POP        AF
        RET
;TEST - testowanie funkcji
;WE: A - rejestr testowany
;WY: CY=1 wcisnieto klawisz CE
;    CY=1 i Z=1 klawisz funkcyjny
;    Z=0 - klawisz inny niz funkcyjny
TEST:
        CP        PLUS
        JR        Z,TE1
        CP        MINUS
        JR        Z,TE1
        CP        RAZY
        JR        Z,TE1
        CP        DZIEL
        JR        Z,TE1
        CP        CES1
        SCF
        JR        Z,TE2        ;CY=1 wcisnieto CE
        CP        ROWN_K
        JR        Z,TE1
        OR        A
        RET        NZ        ;Z=0 CY=0
        LD        C,0
        INC        C
        RET                ;Z=0 CY=0 A=0
TE1:
        PUSH        AF
        LD        A,(STAT1)
        LD        (STAT),A
        POP        AF
        LD        (STAT1),A
TE2:
        RET
;POBR - pobranie znakow do bufora
;WE: HL=BUF
POBR:        
        CALL        CI
POBRAN:
        CALL        TEST        ;Testowanie A
        RET        C        ;Wroc gdy CE
        JR        NZ,POB1
        LD        A,(HL)
        OR        A
        RET        NZ        ;Klawisz funkcyjny
        JR        POBR
POB1:
        CP        KROP_K
        JR        NZ,POB2
        LD        A,(HL)        ;Wcisnieto kropke
        OR        A
        JR        NZ,POB3
        INC        (HL)
        RST        CLR        ;Zerowanie wyswietlacza
        defb        80H
        LD        C,0
        CALL        CO
        defb        10H
POB3:
        INC        HL        ;Po przecinku
        LD        A,(HL)
        OR        A
        DEC        HL        ;Odtworzenie HL
        JR        NZ,POBR
        INC        HL        ;Po przecinku
        INC        (HL)        ;Pierwsza kropka
        DEC        HL
        LD        A,(BWYS)
        OR        80H         ;Dobicie kropki
        LD        (BWYS),A
        JR        POBR
POB2:
        OR        A
        LD        C,A        ;Ochrona A
        JR        NZ,POB5        ;Klaw. inny niz 0
        LD        A,(HL)        ;Ilosc znakow w BUF
        OR        A
        JR        NZ,POB5
        RST        CLR
        defb        80H
        LD        C,0
        CALL        CO
        defb        10H
        JR        POBR        ;Bufor pusty
;Testowanie czy bufor przepelniony
POB5:
        LD        A,(HL)        ;Ilosc znakow w buf.
        CP        8
        JR        NC,POBR        ;Bufor pelny
        LD        A,C
        CP        0AH        ;Czy cyfry 0-9
        JR        NC,POBR ;Znak nielegalny
        LD        A,(HL)
        OR        A
        JR        NZ,POB4        ;Sa znaki w buforze
        RST        CLR        ;Brak znakow
        defb        80H
POB4:
        CALL        CO
        defb        80H
        PUSH        HL
        CALL        PLEW        ;Wpis rej. C do BUF
        POP        HL
        JR        POBR
;WYSW1_K - Wyswietl. zawartosci bufora na wyswiet.
;WE: HL- adres bufora
WYSW1_K:
        PUSH        HL
        CALL        LZER        ;Likwidacja zer
        POP        HL
        RST        CLR        ;Kasowanie wyswietl.
        defb         80H
        LD        A,(HL)        ;Ilosc znakow w BUF
        OR        A        ;CY=0
        RRA                ;Dzielenie przez 2
        LD        C,A
        LD        B,0
        PUSH        AF        ;Ochrona CY
        ADD        HL,BC        ;Koniec bufora
        INC        HL
        LD        B,C
        POP        AF
        JR        NC,WYS1
;Wyswietlenie nieparzystej liczby
        INC        HL
        LD        A,(HL)
        AND        0FH
        LD        C,A        ;Nieparzysta cyfra
        CALL        CO
        defb        80H
        DEC        HL
        INC        B
        DEC        B
        RET        Z
WYS1:
        LD        A,(HL)        ;Parzysta liczba
        RRCA
        RRCA
        RRCA
        RRCA
        AND        0FH
        LD        C,A        ;Starsza cyfra
        CALL        CO
        defb        80H
        LD        A,(HL)
        AND        0FH
        LD        C,A        ;Mlodsza cyfra
        CALL        CO
        defb        80H
        DEC        HL
        DJNZ        WYS1
        LD        A,(HL)        ;Polozenie kropki
        CP        2
        RET        C        ;Brak kropki
        LD        HL,BWYS
        DEC        A
        LD        C,A
        LD        B,0
        ADD        HL,BC
        LD        A,(HL)
        OR        80H        ;Dobicie kropki
        LD        (HL),A
        RET
;Wykonanie operacji arytmetycznej
XOPY:
        CALL        LZERX
        LD        A,(STAT) ;Kod operacji
        CP        PLUS
        JR        Z,PLUSX
        CP        MINUS
        JR        Z,MINUSX
        CP        RAZY
        JP        Z,RAZYX
        CP        DZIEL
        JP        Z,DZIELX
        RET
;Likwidacja nic nie znaczacych zer w buforach
LZERX:
        LD        HL,BUFX
        CALL        LZER
        LD        HL,BUFY
        CALL        LZER
        RET
;Operacja dodawania BUFX=BUFX+BUFY
PLUSX:
        CALL        FORM        ;Formowanie buforow
        LD        HL,BUFX+2
        LD        DE,BUFY+2
        OR        A        ;CY=0
        LD        B,8        ;Dlugosc buforow
SUM:
        LD        A,(DE)        ;BUFY
        ADC        A,(HL)
        DAA
        LD        (HL),A
        INC        HL
        INC        DE
        DJNZ        SUM
        CALL        FORMX        ;Formowanie BUFX
        CALL        LZERX
        RET
;Operacja odejmowania BUFX=BUFX-BUFY
MINUSX:
        CALL        FORM
        LD        HL,BUFX+2
        LD        DE,BUFY+2
        OR        A
        LD        B,8
MIN_K:
        LD        A,(DE)
        LD        C,A
        LD        A,(HL)
        SBC        A,C
        DAA
        LD        (HL),A
        INC        HL
        INC        DE
        DJNZ        MIN_K
        CALL        FORMX
        CALL        LZERX
        RET
;Formowanie bufora BUFX
FORMX:
        LD        B,16        ;Max. 16 cyfr w BUFX
        LD        HL,BUFX+9
MX2:
        LD        A,(HL)        ;Ostatni bajt
        AND        0F0H        ;Starszy bajt
        JR        NZ,MX1
        DEC        B
        LD        A,(HL)
        AND        0FH        ;Mlodszy bajt
        JR        NZ,MX1
        DEC        HL
        DJNZ        MX2
        INC        B        ;Bufor pusty
MX1:
        LD        HL,BUFX
        LD        (HL),B        ;Nowa dlugosc BUFX
        INC        HL
        LD        A,B
        CP        (HL)
        RET        NC
        LD        A,(HL)
        DEC        HL
        LD        (HL),A
        RET
        RET
;Operacja mnozenia BUFX=BUFX*BUFY
RAZYX:
        CALL        TRANS        ;Dublowanie buforow
        CALL        PRZEC        ;Ustawienie przecinka
        CALL        RAZ        ;Operacja mnozenia
        CALL        FORMX        ;Formowanie BUFX
        RET
;TRANS - dublowanie buforow BUFX i BUFY
TRANS:
        LD        HL,BUFX
        LD        DE,BUFX1
        LD        BC,10
        LDIR
        LD        HL,BUFY
        LD        DE,BUFY1
        LD        BC,10
        LDIR
;Kasowanie bufora BUFX
        LD        HL,BUFX
        CALL        CLRBUF
        RET
;PRZEC - obliczenie polozenia przecinka
PRZEC:
        LD        A,(BUFX1+1)
        DEC        A
        LD        B,A
        LD        A,(BUFY1+1)
        DEC        A
        ADD        A,B
        INC        A
        LD        (BUFX+1),A
        RET
;RAZ - Mnozenie BUFX=BUFY1*BUFX1
RAZ:
        LD        HL,BUFY1
        LD        A,(HL)
        OR        A
        RET        Z        ;Koniec mnozenia
        CALL        PRAWO
        LD        B,A        ;Najmlodsza cyfra
        OR        A
        JR        Z,RAZ1
RAZ2:
        CALL        PLUSX1
        DJNZ        RAZ2
RAZ1:
        LD        HL,BUFX1
        LD        C,0
        CALL        PLEW        ;Przesuniecie w lewo
        JR        RAZ
;PLUSX1 - operacja dodawania BUFX=BUFX+BUFX1
PLUSX1:
        PUSH        BC
        LD        HL,BUFX+2
        LD        DE,BUFX1+2
        OR        A        ;CY=0
        LD        B,8
PL1:
        LD        A,(DE)
        ADC        A,(HL)
        DAA
        LD        (HL),A
        INC        HL
        INC        DE
        DJNZ        PL1
        POP        BC
        RET
;*******************************************
;DZIELX - dzielenie  BUFX=BUFX:BUFY
DZIELX:
        CALL        FORMXY        ;Formowanie BUFX BUFY
        CALL        TRANS        ;Dublowanie buforow
        CALL        DZIEL1
        CALL        LZERX        ;Likwidacja zer
        JP         FORMX
;Dzielenie BUFX=BUFX1:BUFY1
DZIEL1:
        LD        A,(BUFY1) ;Dugosc liczby
        LD        C,A
DI2:
        LD        A,(BUFX1)
        CP        C
        LD        B,9
        JR        C,DI6        ;Liczba ulamkowa
        SUB        C
        LD        B,A
        OR        A
        JR        NZ,DI3
        LD        B,9        ;Ilosc cyfr
DI6:
        CALL        DZIELA
        CALL        BUFXL
DI1:
        LD        HL,BUFX        ;Zaznaczenie przecinka
        INC        HL
        INC        (HL)
DI4:        CALL        DZIELA
        CALL        BUFXL
        DJNZ        DI4
        RET
;
DI3:
        CALL        PBUFY1        ;Dostawienie BUFY1
        LD        C,0
DI5:        INC        C
        CALL        DZIELA
        CALL        BUFYR        ;Przes. w prawo BUFY
        DJNZ        DI5
        LD        A,9
        SUB        C
        RET        C        ;Bufor BUFX pelny
        LD        B,A
        JP        DI6
;PBUFY1 - przesuniecie BUFY1 w lewo o rej.B
;WE: B - ilosc przesuniec
PBUFY1:
        PUSH        BC
PB1K:        LD        HL,BUFY1
        LD        C,0
        PUSH         BC
        CALL        PLEW
        POP        BC
        DJNZ        PB1K
        POP        BC
        RET
;BUFYR - przesuniecie BUFY1 w prawo o 1
BUFYR:
        PUSH        BC
        LD        HL,BUFY1
        CALL        PRAWO
        POP        BC
        RET
;BUFXL - przesuniecie BUFX1 w lewo o 1
BUFXL:
        PUSH        BC
        LD        HL,BUFX1
        LD        C,0
        CALL        PLEW
        POP        BC
        RET
;DZIELA - dzielenie jednej cyfry
DZIELA:
        PUSH        BC
        LD        B,0
DZ1:        INC        B
        CALL        ODEJM
        JR        NC,DZ1
        DEC        B
        CALL        DODAJ
        LD        HL,BUFX
        LD        C,B        ;Cyfra do wpisania
        CALL        PLEW
        POP        BC
        RET
;DODAJ - BUFX1=BUFX1+BUFY1
DODAJ:
        PUSH        BC
        LD        HL,BUFX1+2
        LD        DE,BUFY1+2
        LD        B,8
        OR        A        ;CY=0
DOD1:        LD        A,(DE)
        ADC        A,(HL)
        DAA
        LD        (HL),A
        INC        HL
        INC        DE
        DJNZ        DOD1
        POP        BC
        RET
;ODEJM  BUFX1=BUFX1-BUFY1
;CY=1 error
ODEJM:
        PUSH        BC
        LD        HL,BUFX1+2
        LD        DE,BUFY1+2
        OR        A        ;CY=0
        LD        B,8
ODE1:        LD        A,(DE)
        LD        C,A
        LD        A,(HL)
        SBC        A,C
        DAA
        LD        (HL),A
        INC        HL
        INC        DE
        DJNZ        ODE1
        POP        BC
        RET
;FORMXY - likwidacja cyfr po przecinku
FORMXY:
        CALL        LZERX        ;Likwidacja zer
        LD        A,(BUFX+1)
        DEC        A
        LD        B,A
        LD        (BUFX+1),A
        LD        A,(BUFY+1)
        DEC        A
        LD        (BUFY+1),A
        CP        B
        JR        C,FM1
        LD        B,A        ;Wiecej zer
FM1:        PUSH        BC
        LD        HL,BUFX
        CALL        FORB
        POP        BC
        LD        HL,BUFY
        CALL        FORB
        CALL         FORMX
        CALL        FORMY
        RET
;FORB likwidacja zer po przecinku
;WE: HL=BUF
FORB:
        INC        B
FR2:        DEC        B
        RET        Z
        INC        HL
        DEC        (HL)
        INC        (HL)
        JR        Z,FR1
        DEC        (HL)
        DEC        HL
        JR        FR2
FR1:        DEC        HL
        LD        C,0
        PUSH        HL
        PUSH        BC
        CALL        PLEW
        POP        BC
        POP        HL
        JR        FR2
;Formowanie bufora BUFY
FORMY:
        LD        B,16
        LD        HL,BUFY+9
MY2:        LD        A,(HL)        ;Ostatni bajt
        AND        0F0H
        JR        NZ,MY1
        DEC        B
        LD        A,(HL)
        AND        0FH        ;Mlodszy bajt
        JR        NZ,MY1
        DEC        HL
        DJNZ        MY2
        JP        ERRO_K        ;Dzielenie przez 0
MY1:        LD        HL,BUFY
        LD        (HL),B        ;Nowa dlugosc BUFY
        RET
ERRO_K:
        POP        AF        ;Likwidacja CALL
        POP        AF
        POP        AF
        JP        KAL5
;*****************************************
; *83 - przegladanie i modyfikacja pamieci
;       z suma kontrolna
;*****************************************
M83:        CALL        PARAM        ;Adres poczatku
        defb        40H
        RET        NC        ;Gdy SPAC
MU4:        LD        B,0        ;Zer. sumy kontrolnej
MU0:        RST        LADR        ;Wyswietl. adresu
        defb        43H
        LD        A,(HL)        ;Pobranie danej
        RST        LBYTE        ;Wyswietlenie danej
        defb        20H
        RST        TI1        ;Pobr. pierwsz. znaku
        JR        C,MU1        ;Wcisnieto CR
        JR        NZ,MU3        ;Inny niz SPAC, CR
;Wcisnieto SPACJE
;Cofniecie adresu na poczatek bloku
MU5:        LD        A,L
        AND        0FH
        JR        Z,MU4
        DEC        HL
        JR        MU5
;Wcisnieto znak inny niz CR lub SPAC
MU3:        CP        10H        ;Czy cyfra szesnast.
        RET        NC        ;Inny niz cyfra
        LD        C,A        ;Ochrona cyfry
        RST        CLR
        defb        20H
        CALL        CO1        ;Wyswietlenie cyfry
        LD        A,C        ;Odtworzenie cyfry
        EX        DE,HL        ;Ochrona HL
        CALL        PARA1        ;Pobranie drugiej cyf.
        EX        DE,HL        ;Odtworzenie HL
        JR        NC,MU5        ;Zakonczono klaw. SPAC
;Wprowadzanie zakonczono klawiszem CR
        LD        (HL),E        ;Modyfikacja komorki
        LD        A,E
        JR        MU1A
MU1:        LD        A,(HL)
MU1A:        ADD        A,B        ;Suma kontrolna
        LD        B,A
        INC        HL
;Sprawdzenie czy koniec bloku
        LD        A,L
        AND        0FH
        JR        NZ,MU0        ;Nie koniec
;Pobranie sumy kontrolnej
        PUSH        HL        ;Ochrona HL
        RST        CLR
        defb        70H
        LD        HL,KOP1        ;Suma
        CALL        PRINT
        defb        43H
        CALL        PARAM        ;Pobranie sumy
        defb        20H
        LD        A,B        ;Pobranie sumy
        SUB        L        ;Porownanie sumy
        POP        HL        ;Odtworzenie HL
        JR        Z,MU4        ;Dobrze
;Blad sumy kontrolnej
        PUSH        HL
        LD        HL,KOP2        ;Error
        CALL        PRINT
        defb        70H
;Realizacja opoznienia
        LD        HL,60000
MU6:        DEC        HL
        LD        A,L
        OR        H
        JR        NZ,MU6
        RST        CLR
        defb        70H
        POP        HL
        DEC        HL
        JP        MU5        ;Cofniecie na poczat.
;KOMUNIKATY
KOP1:   defb        6DH,1CH,54H,77H,255 ;Suma
KOP2:   defb        0,0,79H,50H,50H,5CH,50H,255 ;Error
;****************************************
; *80 - wejscie do EPROM uzytkownika.
;       skok do adr.4020H jesli spelniony
;       jest warunek (4001H)=55H
;****************************************
WEJUZ:  LD        A,(4001H)
        CP        55H
        JP        Z,4020H
        JP        ERROR2        ;EPROM nie wlozony
        defw       0FFFFH


;UWAGA: Programator wykorzystuje komorke (LCI-2)/FFE6 str 149 w MIK05
;       Program EMULATORA MikSID wykorzystuje komorke (LCI-1)/FFE7

;        TITLE        CA88 MONITOR V1.0
;        SUBTTL        Copyright (C)1989 "MIK"Stanislaw Gardynik 05-090 Raszyn
;**********************************************
;***                                        ***
;***   CA88 (C)1989 "MIK"Stanislaw Gardynik ***
;***   ==================================== ***
;***                                        ***
;***   OBSLUGA: Zegara czasu rzeczywistego  ***
;***            Tablicy zalaczen/wylaczen   ***
;***                    dla 5 urzadzen      ***
;***            Komputerowej pozytywki      ***
;***            Dwoch budzikow z drzemkami  ***
;***            Stopera                     ***
;***            Timera                      ***
;***            Notatnika                   ***
;***            Komputerowe sterowanie      ***
;***            swiatlami                   ***
;***            Odtwarzanie melodii z efek- ***
;***            tami swietlnymi             ***
;***            EDYTOR tablicy zalacz/wylacz***
;***                                        ***
;**********************************************
;Slowa sterujace dla Z80A CTC
;Zobacz pkt 4.2 w MIK04
;CCR0_8/FF-tryb licznik. Przerwania odblok.
CCR0_8:       EQU        0FFH        ;Tryb LICZNIK
TC0_8:        EQU        60H        ;TEMPO melodii
TEMPS:        EQU        8        ;Stala dla TEMPOS
;Stos uzytkownika
;TOS:        EQU        0FF8DH        ;Stos systemowy
;
;Konfiguracja portu uzytkownika
;PA,PB,PC - porty wyjsciowe
KONF2:        EQU        80H        ;str.140 w MIK04
;        ORG        1000H
;*******************************************
;*******   CA88 MONITOR      ***************
;*******************************************
CA88P:        LD        SP,TOS
        DI                ;Zabronienie przerwan
        CALL        TTZAL        ;Czy TZAL istnieje
        JR        Z,OMPR        ;TZAL istnieje
;Inicjacja portu uzytkownika 
        LD        A,KONF2        ;Str.140 w MIK04
        OUT        (CONTR2),A
;Zerowanie obszaru zmiennych
        LD        B,TZALX-SLCI
        LD        HL,SLCI
        XOR        A        ;A=0
INTB:        LD        (HL),A
        INC        HL
        DJNZ        INTB
;Inicjacja tablic TZAL, TMEL i TGRA
        CALL        INITTM        ;TMEL i TGRA
        CALL        INITT        ;TZAL
;Ustawienie potencjometru dla swiatel
        LD        A,50        ;50*2mS=100mS
        LD        (POTENC),A
OMPR:
;Uczulenie procedur systemowych CA80
;    na klawisz "G"
;
        LD        HL,CI88
        LD        (CI+1),HL ;Uczulenie na "G"
;Zapewnienie nieprzerywalnosci wykonania
;procedury CSTS. Procedura CSTS wywolywa-
;na jest rowniez z poziomu przerwan INT.
        LD        HL,CSTS88
        LD        (CSTS+1),HL
;Podpiecie pod przerwania niemaskowalne NMI
;procedury NMI88 obslugujacej dodatkowy
;zegar czasu rzeczywistego.
;Zobacz pkt 1.7.2 w MIK05
;
        LD        HL,NMI88 ;Adres procedury
        LD        (NMIU+1),HL ;Ust.adresu
        LD        A,0C3H        ;Kod.rozk. JP nn
        LD        (NMIU),A ;Podpiecie NMI88 !
;Proba inicjacji pozytywki
;Jesli TMEL lub TGRA nie istnieje to CA88
;zglosi sie komunikatem "Err CA88"
        CALL        INPO
;.COMMENT%
;*******************************************
;*** Petla glowna programu MONITORA CA88 ***
;*******************************************
;%
CA88:        LD        SP,TOS
        RST        CLR        ;Zerowanie wyswietl.
        defb        80H
CA88A:        LD        HL,KOM81
        CALL        PRINT
        defb        40H
        CALL        TI
        defb        17H
        LD        E,A        ;Nr. zlecenia
        CP        LCTX   ;10h
        JP        NC,ER88
        RST        CLR        ;Zerow. wyswietl.
        defb        70H
        LD        HL,CA88
        PUSH        HL        ;Pseudo CALL
        LD        C,2        ;Dla EXPR
        LD        HL,CTBLX ;Adr. tablicy rozejsc
        LD        D,0
        ADD        HL,DE
        ADD        HL,DE
;Pobranie adresu procedury
        LD        E,(HL)
        INC        HL
        LD        D,(HL)
        EX        DE,HL
        JP        (HL)        ;Pseudo CALL
;Tablica rozejsc do zlecen
CTBLX:  defw        Z0        ;Wyswietl. czasu
        defw        M1        ;Ustaw. GODZ/MIN/SEK
        defw        Z2        ;Ustaw. ROK/MIES/...
        defw        Z3        ;Ustaw. BUDZIKA1
        defw        Z4        ;Ustaw. BUDZIKA2
        defw        Z5        ;Ster. urzadzeniami
        defw        Z6        ;Adres tabl. TZAL
        defw        Z7        ;Adres TGRA i TMEL
        defw        Z8        ;EDYTOR tabl. TZAL
        defw        Z9        ;STOPER/POWIEKSZAL.
        defw        ZA_8      ;Ustaw.NOTATNIKA
        defw        ZB_8      ;Ustaw.TIMERA
        defw        ZC_8      ;Kas.przerwan
        defw        ZD_8      ;Test.POZYTYWKI
        defw        ZE_8      ;Sterowanie swiatlami
        defw        0FFFFH
LCTX:        EQU        ($-CTBLX)/2
;Uczulenie procedur systemowych na "G"
CI88:        CALL        CIM        ;Str.11 w MIK08
        PUSH        AF        ;Ochrona AF
        CP        10H        ;Kod klaw. "G"
        JP        Z,CA88        ;Do petli glownej
        POP        AF
        RET
;Zapewnienie nieprzerywalnosci proc. CSTS
;Zobacz rys. R15 w MIK04A
CSTS88:        LD        A,I        ;Czy przerw.wlacz.
        JP        PO,CSTSM ;Przerw.wylaczone
;Przerwania wlaczone !!!!
;Ochrona procedury CSTSM
        DI                ;Blokada przerwan
        CALL        CSTSM        ;Str.130 w MIK08
        EI                ;Odblokow.przerw.
        RET
;Obsluga dodatkowego zegara czasu rzeczy-
;wistego w przerwaniu niemaskowalnym NMI.
;Zobacz pkt 1.7.2 w MIK05
;Rejestry AF,HL,DE - chronione na wyzszym
;                    poziomie
;Zmienne zegara jak na str 149 w MIK05
NMI88:
        LD        HL,SLCI        ;Adr.zmiennych
;SLCI - licznik zmniejszany dopoki zero
        LD        A,(HL)
        OR        A
        JR        Z,SL11        ;SLCI=0
        DEC        (HL)
SL11:        INC        HL        ;Wskaz.STIME
        DEC        (HL)        ;Licznik MODULO256
        INC        HL        ;Wskazuje miliSEK
        DEC        (HL)        ;Czekanie az 10mSEK
        RET        NZ
        LD        (HL),5        ;5*2mSEK = 10mSEK
        INC        HL        ;Wskazuje setneSEK
        EX        DE,HL        ;Ochrona HL
;Obsluga powiekszalnika w przerwaniu NMI
;Zlecenie #9 - w CA88 MONITOR
        LD        HL,SETPOW ;setneSEK powiek.
        LD        A,(HL)        ;Pobranie setSEK
        OR        A        ;CY=0 Wazne dla DAA
        DEC        A        ;Liczenie do tylu
        DAA                ;Licz.w kodzie BCD
        LD        (HL),A        ;Schow.setSEK
;Po wykonaniu DAA moze wystapic pozyczka
;nalezy ja odjac od SEKund
        INC        HL        ;Mlodszy bajt SEKund
        LD        A,(HL)        ;Pobr. SEKund
        SBC        A,0        ;Odjecie pozyczki
        DAA                ;Licz.w kodzie BCD
        LD        (HL),A        ;Mlodszy bajt SEK
        INC        HL
        LD        A,(HL)        ;Starszy bajt SEKund
        SBC        A,0        ;Odjecie pozyczki
        DAA                ;Kod BCD
        LD        (HL),A        ;Starszy bajt SEKund
;Powrot do obslugi zegara czasu rzeczywistego
        EX        DE,HL        ;Odtworzenie HL
        LD        A,(HL)        ;setne SEK
        OR        A        ;CY=0 Wazne dla DAA
        INC        A        ;Nie zmienia CY !!
        DAA                ;Liczenie w kod. BCD
        LD        (HL),A        ;setne SEK
        RET        NZ        ;(HL)=0-99
        INC        HL        ;Wskazuje SEKundy
        LD        A,(HL)        ;Pobranie SEK
        OR        A        ;CY=0 Wazne dla DAA
        INC        A        ;Zobacz str.43 w MIK04
        DAA                ;Licz. w kodzie BCD
        LD        (HL),A        ;Wpisanie SEK
        CP        60H        ;0-59
        RET        C        ;0-59
        XOR        A        ;A=0, CY=0
        LD        (HL),A        ;Zerowanie SEK
        INC        HL        ;Wskazuje MIN
;Obsluga TIMERA w przerwaniu NMI
;Liczenie do tylu w kodzie BCD
        LD        A,(TIMERX) ;Czas TIMERA
        OR        A        ;CY=0 Wazne dla DAA
        DEC        A
        DAA                ;Kod BCD
        LD        (TIMERX),A
;Wznowienie obslugi dodatkowego zegara czasu
;rzeczywistego
        LD        A,(HL)        ;Pobranie MINut
;Zamiast sekwencji  OR   A
;                   INC  A
;mozna uzyc:
        ADD        A,1        ;Ustawia rowniz CY
        DAA                ;Licz. w kodzie BCD
        LD        (HL),A        ;Ustawienie MINut
        CP        60H        ;0-59 wart.legalne
        RET        C
        XOR        A        ;A=0, CY=0
        LD        (HL),A        ;Zerowanie MINut
        INC        HL        ;Wskazuje GODZ
        LD        A,(HL)        ;Pobranie GODZ
        INC        A
        DAA                ;Liczenie w BCD
        LD        (HL),A        ;0-99 GODZ legalne
        RET
;.COMMENT%
;********************************************
;*** Obsluga zlecen programu CA88 MONITOR ***
;********************************************
;%
;Z0 - Wyswietlenie czasu, daty i dni tygod.
;Obsluga tablicy TZAL
;0-3 - wyswietlenie daty
;4-9 - wyswietlenie dnia tygodnia
;  A -wyswietlenie daty NOTATNIKA
;  B -wyswietlenie czasu TIMERA
;  C - wylaczenie kreski
;  D - wlaczenie kreski
;  E - wyswietlenie czasu BUDZIKA1
;  F - wyswietlenie czasu BUDZIKA2
SETW:        POP        AF        ;Zdiecie pseu.RET
Z0:
        LD        C,40H        ;Kod kreski
SETW1:        CALL        COM
        defb        12H
        CALL        COM
        defb        15H
XT0:        CALL        CSTS        ;Czy klaw. wcis.
        JR        C,XT1
        LD        HL,SEK
        CALL        CZASR        ;Wyswietl. czasu
;Obsluga budzika 2 (obslugiwany w INT)
        CALL        CZBUD        ;Czy czas budzen.?
        JR        NZ,NCZA        ;Nie czas
        EI                ;Wlaczen.budz.2
NCZA:        CALL        BUD1        ;Obsluga budzika1
        CALL        OBTZAL        ;Obsluga tab. TZAL
        CALL        TIMER        ;Obsluga TIMERA
        CALL        NOTAT        ;Obsluga NOTATNIKA
        JR        XT0
XT1:        CP        4
        JR        NC,XT2
;0-3 - wyswietlenie daty
        LD        HL,DNIM
        CALL        CZASR
        JR        XT0
XT2:        CP        0AH
        JR        NC,XT3
;4-9 - wyswietlenie dnia tygodnia
        LD        HL,TABD
        LD        A,(DNITYG)
        CPL
        AND        7
        LD        E,A
        LD        D,0
        ADD        HL,DE
        ADD        HL,DE        ;HL-adres w TABD
        CALL        WYSKOM  ;Wysw. dni tygod.
        JR        XT0
;Wyliczenie adresu rozejscia do procedur
XT3:
        CP        10H        ;Tylko klaw. A-F
        RET        Z        ;Klawisz "G"
        JR        NC,XT0
        SUB        0AH
        LD        E,A        ;Nr. procedury
        LD        D,0
        LD        HL,XT0        ;Adr. powrotu
        PUSH        HL        ;Pseudo CALL
        LD        HL,TABR ;Tablica rozejsc
        ADD        HL,DE
        ADD        HL,DE
;Pobranie adresu procedury
        LD        A,(HL)        ;Mlodszy bajt
        INC        HL
        LD        H,(HL)        ;Starszy bajt
        LD        L,A
        JP        (HL)        ;Pseudo CALL
;Tablica klawiszy A-F
TABR:
        defw        NOTATP        ;A - NOTATNIK
        defw        TIMEP        ;B - TIMER
        defw        RESWA        ;C - wyl.kreske
        defw        SETW        ;D - wlacz kreske
        defw        WBUDZ1        ;E - BUDZIK1
        defw        WBUDZ2  ;F - BUDZIK2
; A - wyswietlenie NOTATNIKA
NOTATP:        LD        HL,NOTATX ;Adr.NOTAT.
        CALL        CZASK        ;Wysw.DATY notatn.
        LD        HL,TBU3
        CALL        WYSKOM        ;Komunikat nT
        LD        HL,STBUD ;Zobacz Z3:
        BIT        3,(HL)
        RET        Z        ;NOTAT. wylaczony
;Dobicie kropki na CYF0
NOT1:        LD        HL,CYF0        ;Str.149 w MIK05
        SET        7,(HL)        ;Dobicie kropki
        RET
; B - Wyswietlenie TIMERA
TIMEP:        LD        HL,TIMUZ ;Adr.TIMERA
        CALL        CZASK        ;Wysw.CZAS.UZ.
        LD        HL,TBU4
        CALL        WYSKOM        ;Komunikat TM
        LD        HL,STBUD ;Zobacz Z3:
        BIT        2,(HL)
        RET        Z        ;TIMER wylaczony
        JR        NOT1
; D - wylaczenie kreski
RESWA:        LD        C,0
        POP        AF        ;Pseudo.CALL
        JP        SETW1
; E - wyswietlenie czasu BUDZIKA1
WBUDZ1:        LD        HL,DRZEM1 ;Drzemka 1
        CALL        CZASR        ;Wysw. budz.1
;Testowanie budzika 1
        LD        A,(STBUD) ;Zobacz Z3:
        BIT        0,A        ;Czy wlaczony
        RET        Z        ;Nie
;Budzik wlaczony. Porownanie czasow
        LD        DE,(TBUDX1) ;Czas budzenia
        LD        HL,(MIN) ;Czas rzeczywisty
        OR        A        ;CY=0
        SBC        HL,DE
        JR        NZ,NOT1        ;Dobicie kropki
;Czas budzenia. Budzik dzwoni !
        LD        A,(DRZEM1) ;Drzemka 1
        OR        A
        JP        Z,RESB1        ;Wylacz budz.1
        CALL        DODAJ_8        ;Dodanie drzemki
        LD        (TBUDX1),DE ;Nowy czas budz.
        RET
; F - wyswietlenie czasu BUDZIKA2
WBUDZ2:        LD        HL,DRZEM2
        CALL        CZASR        ;Wysw.budzika 2
        LD        A,I        ;P/V=IFF
        JP        PO,WBU1        ;Przerw. wylaczone
;Przerwania wlaczone
        LD        HL,CYF1 ;Str.149 w MIK05
        SET        7,(HL)        ;Dobicie kropki
WBU1:        LD        A,(STBUD)
        BIT        1,A
        RET        Z        ;BUDZ2 wylaczony
        JR        NOT1
;Obsluga budzika 1
BUD1:
        LD        A,(STBUD) ;Zobacz Z3:
        BIT        0,A
        RET        Z        ;Budz1 wylaczony
;Sprawdzenie zgodnosci czasow
        LD        DE,(MIN) ;Czas rzeczyw.
        LD        HL,(TBUDX1) ;Czas budzika
        OR        A        ;CY=0
        SBC        HL,DE        ;Porown.czasow
        RET        NZ        ;Czasy rozne
        LD        A,(LCI)        ;Str.149 w MIK05
        OR        A
        RET        NZ
        LD        HL,3F7FH
        LD        (LCI),HL ;Str.22 w MIK05
        RET
;DODAJ_8- dodanie drzemki do czasu budzenia
;Wej: DE=GODZ/MIN -czas budzenia
;      A=MIN      -drzemka
;Wyj: DE=DE+A
DODAJ_8:       
        CP        60H
        JR        C,DZ2        ;0-59
        SUB        60H        ;Odjecie 1 godz
        PUSH        AF        ;Ochrona MIN
        LD        A,D        ;GODZ
        INC        A
        DAA                ;W kodzie BCD
        LD        D,A
        POP        AF        ;Odtworzenie MIN
DZ2:        ADD        A,E        ;Dodanie MIN
        DAA                ;W kodzie BCD
        JR        NC,DZ3        ;A= 0-99
        PUSH        AF
        OR        A        ;CY=0
        LD        A,D        ;GODZ
        INC        A
        DAA                ;BCD
        LD        D,A
        POP        AF        ;MIN
        ADD        A,40H        ;Dodanie uzupel.
DZ3:        LD        E,A        ;MIN
        CP        60H
        JR        C,DZ4        ;0-59
        SUB        60H
        LD        E,A        ;Nowe MIN
        LD        A,D        ;GODZ
        INC        A
        DAA                ;BCD
        LD        D,A        ;GODZ
DZ4:        LD        A,D
        SUB        24H
        RET        C        ;GODZ= 0-23
        LD        D,A
        RET
;Wyswietlenie dnia tygodnia
WYSKOM:        LD        DE,CYF1        ;Str.149 w MIK05
        LD        A,(HL)
        LD        (DE),A
        INC        HL
        DEC        DE
        LD        A,(HL)
        LD        (DE),A
        RET
;CZASR - dzialanie jak CZAS lecz nie
;        wyswietlanie zera na PWYS=17H
;
CZASR:        LD        A,(HL) ; sekundy
        RST        LBYTE
        defb        20H
        INC        HL
CZASK:        LD        A,(HL) ; minuty
        RST        LBYTE
        defb        23H
        INC        HL
        LD        A,(HL) ; godziny
        AND        0F0H
        JR        NZ,CZR
        XOR        A        ;A=0
        LD        (CYF1+6),A ;str 149 w MIK05
        LD        C,(HL)
        CALL        CO
        defb        16H
CZR1:        DEC        HL
        DEC        HL        ;Odtworzenie HL
        RET
CZR:        LD        A,(HL)
        RST        LBYTE
        defb        26H
        JR        CZR1
;TABD - tablica dni tygodnia
TABD:   defb        73H,54H        ;Pn
        defb        1CH,31H        ;Wt
        defb        6DH,50H        ;Sr
        defb        39H,1CH        ;Cz
        defb        73H,31H        ;Pt
        defb        6DH,5CH        ;So
        defb        54H,79H        ;nE
;TBU - tablica NOTATNIKA i TIMERA
TBU3:        defb        54H,31H ;nT
TBU4:        defb        31H,37H ;TM
;Ustawienie ROK/MIES/DNIM/DNITYG
Z2:        CALL        M2        ;str.19 w MIK08
        LD        HL,DNITYG
        LD        A,(HL)
        CPL
        INC        A
        AND        7        ;3 najmlodsze bity
        LD        (HL),A
        RET
;Ustawienie GOCZ/MIN/DRZEMKA dla budzika 1
;Znaczenie bitow bajtu (STBUD)
; b0=1 - budzik 1 wlaczony
; b0=0 - budzik 1 wylaczony
; b1=1 - budzik 2 wlaczony
; b1=0 - budzik 2 wylaczony
; b2=1 - timer wlaczony
; b2=0 - timer wylaczony
; b3=1 - notatnik wlaczony
; b3=0 - notatnik wylaczony
; b4=1 - efekty swietlne w negatywie
; b4=0 - efekty swietlne w pozytywie
; b5=1 - byla zmiana nuty (proced.GRANIE)
; b5=0 - nie bylo zmiany nuty
Z3:        CALL        EXPRB
        JR        NC,RESB1 ;Wylacz budz1
;Wlaczenie budzika1
        LD        (TBUDX1),HL ;Ust. czasu
        LD        A,C        ;Drzemka 1
        LD        (DRZEM1),A ;Ustaw.drzemk.1
        LD        HL,STBUD
        SET        0,(HL)
        RET
RESB1:        LD        HL,STBUD
        RES        0,(HL)
        RET
;Ustawienie GODZ/MIN budzika 2
Z4:        CALL        EXPRB
        JR        NC,RESB2 ;Wylacz budz2
;Sprawdzenie poprawnosci tabl. TMEL,TGRA
        CALL        INPO
;Ustawienie budzika 2
        LD        A,C        ;Drzemka 2
        LD        (DRZEM2),A
        LD        (TBUDX2),HL ;Ust.czasu
        LD        HL,STBUD ;Zobacz Z3:
        SET        1,(HL)
        RET
RESB2:        LD        HL,STBUD ;Zobacz Z3:
        RES        1,(HL)
        RET
;Pobranie GODZ/MIN/DRZEMKI z bad. poprawn.
;Wyj: CY=1 parametry legalne
;     CY=0 parametry nielegalne
EXPRB:        LD        C,3        ;3 parametry
        CALL        EXPRW        ;Liczby dzisietne
        defb        20H
        POP        BC        ;C-drzemka
        POP        DE        ;E-MIN
        POP        HL        ;L-GODZ
        LD        H,L
        LD        L,E        ;HL=GODZ/MIN
        LD        A,C
        CP        99H        ;Czy drzemka legal.
        RET        NC        ;Nielegalne
        LD        A,L
        CP        60H        ;Badanie MIN
        RET        NC        ;MIN-nielegalne
        LD        A,H        ;Badanie G0DZ
        CP        24H        ;CY=1 Dobrze
        RET
;Z6 - deklaracja adr. TZAL.
;     wyswietlenie poczatku i konca TZAL
;#6[0][.][TZAL][.][0][=]-bez zerow.TZAL
;#6[0][.][TZAL][.][1][=]-z zerowan.TZAL
;#6[1][=] - wysw. pocz. i konca TZAL
Z6:
        CALL        PARAW
        defb        10H
        PUSH        AF
        LD        A,L
        AND        0FH        ;Mlodsza cyfra
        CP        2
        JP        NC,ER88
;Wcisnieto 0 abo 1
        OR        A
        JR        NZ,WYSTZ ;Wyswietlenie TZAL
        POP        AF
        JP        C,ER88        ;Klawisz CR
;Wcisnieto klawisz SPAC
;Pobranie adresu TZAL
        LD        C,2
        CALL        EXPR        ;Pobr. 2 param.
        defb        40H
        POP        BC        ;C=0 albo C=1
        POP        HL        ;TZAL
        LD        A,C
        AND        0FH        ;Mlodsza cyfra
        CP        2        ;Musi byc 0 albo 1
        JP        NC,ER88
        LD        (TZALX),HL
        DEC        C
        RET        NZ
        JP        INITTX
;Wyswietlenie pocz. i konca TZAL
WYSTZ:
        POP        AF
;Wcisniet CR lub SPAC 
        CALL        TTZAL        ;Czy TZAL istnieje
        JP        NZ,ER88        ;TZAL nie istnieje
        DEC        HL        ;Poczatek. TZAL
        RST        LADR
        defb        44H
        LD        A,0FFH        ;Kryterium konca
Z6M:        INC        HL
        CP        (HL)
        JR        NZ,Z6M
        RST        LADR        ;Wysw. konca
        defb        40H
        JP        CI
;Z7- deklaracja adresow TMEL i TGRA
;    wyswietlenie TMEL i TGRA
;#7[0][=] - deklaracja firmowych TMEL,TGRA
;#7[0][.][TMEL][.][TGRA][=]-dekl.TMEL,TGRA
;#7[1][=] - wyswietl. TMEL i TGRA
Z7:
        CALL        PARAM        ;Pierwszy parametr
        defb        10H
        PUSH        AF
        LD        A,L
        AND        0FH        ;Mlodsza cyfra
        CP        2
        JR        NC,ER88
;Wcisnieto 0 albo 1
        OR        A
        JR        NZ,WYSTM ;Wyswietl TMEL..
        POP        AF
        JR        C,INITTM        ;Firmowe TMEL..
;Pobranie TMEL i TGRA uzytkownika
        LD        C,2        ;TMEL,TGRA-uzytko.
        CALL        EXPR
        defb        40H
        POP        DE        ;TGRA
        POP        HL        ;TMEL
INITP:        CALL        SPRTAB        ;Spr. TGRA i TMEL
        LD        (TGRAX),DE
        LD        (TMELX),HL
        XOR        A        ;A=0
        LD        (TGRAZ+2),A ;Likw.TESTU poz.
        LD        HL,STAR
        LD        (INTU0),HL ;Procedura przerw.
;Inicjacja ukladu Z80A CTC
        LD        A,CCR0_8        ;LICZNIK+przerwania
        OUT        (CHAN0),A
        LD        A,TC0_8        ;Liczenie modulo TC0_8
        OUT        (CHAN0),A
;Inicjacja TEMPO i TEMPOS
        LD        L,TC0_8        ;Dla TEMPO
        LD        H,TEMPS        ;Dla TEMPOS
        LD        (TEMPO),HL ;Inicjacja
        LD        A,1
        LD        (LICZS),A ;Licznik swiatel
        OUT        (CONTR2),A ;Wylacz.pozytywki
        OUT        (RESI),A ;Kasowanie zgloszen
        EI                ;Odblokowanie przerw.
        RET
;Wyswietlenie TMEL,TGRA
WYSTM:
        POP        AF
        JR        NC,ER88
;Wcisnieto CR
        LD        HL,(TMELX) ;Pobr.TMEL
        LD        DE,(TGRAX) ;Pobr.TGRA
        CALL        SPRTAB        ;SPr. TMEL i TGRA
        RST        LADR        ;TMEL
        defb        44H
        EX        DE,HL
        RST        LADR        ;TGRA
        defb        40H
        JP        CI
;Pobranie firmowych TMEL i TGRA
INITTM:        LD        HL,TMEL
        LD        DE,TGRA
        JR        INITP
;Sprawdzanie tablic TGRA i TMEL
;wej:        HL = TMEL
;       DE = TGRA
SPRTAB:
        LD        A,(HL)
        CP        0AAH
        JR        NZ,ER88
        LD        A,(DE)
        CP        0AAH
        JR        NZ,ER88        ;Error
        RET
;Obsluga bledu
ER88:        LD        SP,TOS
        RST        CLR
        defb        80H
        LD        HL,ER88M
        CALL        PRINT
        defb        35H
        JP        CA88A
ER88M:        defb        79H,50H,50H,0FFH ;Err
KOM81:        defb        39H,77H,7FH,7FH   ;CA88
        defb        0FFH
;Sterowanie liniami urzadzen zewnetrznych
Z5:        CALL        PARAW        ;Pobr.nr.Linii
        defb        10H
        LD        A,L
        AND        0FH
        LD        C,A        ;Numer bitu
        CALL        LEGUZ
        JR        NC,Z5        ;Cyfra nielegalna
        LD        B,C
        INC        B        ;NR.bitu+1
        IN        A,(PC2)
ZLW:        RRA
        DJNZ        ZLW
        CCF                ;CY-sterowany bit
        LD        A,C
        RLA                ;Ustawienie bitu
        OUT        (CONTR2),A ;Str.145 w MIK04
        JR        Z5
;#9[0][=] - Obsluga STOPERA nie niszczaca
;           zegara czasu rzeczywistego
;           Porownaj str 122 w MIK05
;#9[1][=] - Obsluga powiekszalnika
Z9:
        DEC        C        ;1 parametr
        CALL        EXPRW        ;Cyfra dziesietna
        defb        10H
        POP        HL
        LD        A,L
        AND        0FH        ;Tylko 1 cyfra
        CP        2        ;Tylk 0,1 legalne
        JR        NC,ER88
        OR        A
        JR        NZ,POWIEK
ST0:
        ;Zerowanie STOPERA
        LD        HL,SSET        ;setne SEK
        XOR        A        ;A=0
        LD        (HL),A
        INC        HL
        LD        (HL),A        ;SEKundy
        INC        HL
        LD        (HL),A        ;MINuty
;Czekanie na puszczenie klawisza
;z wyswietlaniem czasu stopera
WCIS:        LD        HL,SSET        ;setne SEK
        CALL        CZASR        ;Wyswietl.czasu
        CALL        CSTS        ;Czy klawisz wcis.
        JR        C,WCIS
;Klawisz puszczony
;Wyswietlanie STOPERA dopoty, 
;dopoki klawisz nie zostanie wcisniety
NWCIS:        CALL        CZASR
        CALL        CSTS        ;Czy wcisniety ?
        JR        NC,NWCIS ;Nie wcisniety
;Klawisz wcisniety
        CP        10H        ;Czy klaw. "G"
        RET        Z        ;Powr. do CA88
;Wyswietlenie wyniku
INNY:        CALL        CI
        OR        A
        JR        Z,ST0        ;Start z zerowan.
        JR        WCIS        ;Start bez zerowan.
;Obsluga powiekszalnika
;#9[SEK][=] - tylko SEKundy
;#9[SEK][.][SETNESEK][=] - rowniez setneSEK
POWIEK:        RST        CLR        ;Zerowanie wysw.
        defb        60H
        CALL        WYLPOW        ;Wylacz powieksz.
        CALL        PARAW        ;Pobranie SEKund
        defb        40H
        LD        D,H
        LD        E,L        ;DE-SEKundy
        LD        B,0        ;setneSEK
        JR        C,PWE1        ;Tylko SEK
;Wcisnieto SPAC - pobranie setnychSEK
        RST        LADR        ;Wysw.sekund
        defb        42H
        LD        HL,CYF2        ;Str.149 w MIK05
        SET        7,(HL)        ;Dobicie kropki
        CALL        PARAW        ;setneSEK
        defb        20H
        JR        NC,POWIEK ;Wcisn.SPAC
        LD        B,L        ;setneSEK
;Ustawienie zadanego czasu
PWE1:        RST        CLR
        defb        60H
        CALL        WLPOW        ;Wlacz powieksz.
        LD        A,B        ;SetneSEK
        INC        A
        LD        (SETPOW),A ;Ustaw.setSEK
        LD        (SEKPOW),DE ;Ustaw.SEKund
;Czekanie az zadany czas uplynie
PWE2:        LD        HL,(SEKPOW) ;SEKundy
        RST        LADR        ;Wyswietl.SEKund
        defb        40H
        CALL        CSTS        ;Klaw.wcisniety?
        CP        10H        ;Klawisz "G"
        RET        Z        ;Klaw. "G"
        CP        11H
        JR        Z,POWIEK ;Klawisz SPAC
;Badanie czy czas uplynal
        LD        A,L        ;HL-aktual.SEK
        OR        H
        JR        NZ,PWE2        ;Nie uplynal
;SEKundy=0. Sprawdzenie czy setneSEK=0 ?
        LD        A,(SETPOW)
        OR        A
        JR        NZ,PWE2        ;Czas nie uplynal
;Czas uplynal. Wyswietl.zadanego czasu
        CALL        WYLPOW        ;Wylacz powieksz.
        LD        H,D
        LD        L,E        ;HL- SEKundy
        RST        LADR        ;Wyswietl.SEKund
        defb        42H
        LD        HL,CYF2        ;Str.149 w MIK05
        SET        7,(HL)        ;Dobicie kropki
        LD        A,B        ;SetneSEK
        RST        LBYTE
        defb        20H
        CALL        CI        ;Czek.na wcis.klaw
P4:        CP        11H        ;Czy SPAC
        JR        Z,POWIEK ;Pob.nowy czas
        OR        A
        JR        NZ,PWE1 ;Powt.stary czas
;Wcisnieto klawisz "0"- wlacz.powiekszal.
P3:        CALL        WLPOW        ;Wlacz powiekszal.
P2:        CALL        CI        ;Czek.na wcisn.kl.
        OR        A
        JR        NZ,P2        ;Gdy inny niz "0"
        CALL        WYLPOW        ;Wylacz powiekszal.
        CALL        CI        ;Czek.na wcisn.kl.
        OR        A
        JR        Z,P3        ;Wcisnieto "0"
        JR        P4
;Procedura wlaczenia powiekszalnika
WLPOW:        LD        A,0BH        ;PC5=1
        OUT        (CONTR2),A ;Str.145 w MIK04
        LD        A,8        ;PC4=0
        OUT        (CONTR2),A
        RET
;Procedura wylaczenia powiekszalnika
WYLPOW:        LD        A,0AH        ;PC5=0
        OUT        (CONTR2),A
        LD        A,9        ;PC4=1
        OUT        (CONTR2),A ;Str.145 w MIK04
        RET
;ZA_8 - ustawienie notatnika
; #A[MIES][.][DZIEN][=]
ZA_8:
        CALL        EXPRM        ;Pobranie MIES/DZIEN
        JR        NC,WYLNT ;Wylacz NOTATNIK
        LD        (NOTATX),HL ;Wpis.daty
        LD        HL,STBUD ;Zobacz Z3:
        SET        3,(HL)         ;Wlaczenie NOTAT.
        RET
WYLNT:        LD        HL,STBUD ;Zobacz Z3:
        RES        3,(HL)         ;Wylacz NOTAT
        RET
;Pobranie MIESIAC/DZIEN
;Wyj: CY=1 - parametry legalne
;     CY=0 - parametry nielegalne
EXPRM:
        LD        C,2        ;Dwa parametry
        CALL        EXPRW        ;MIES/DZIEN
        defb        20H
        POP        DE        ;E-dzien
        POP        HL        ;L-miesiac
        LD        H,L
        LD        L,E        ;HL-miesiac/dzien
        LD        A,H        ;Miesiac
        CP        13H
        RET        NC        ;Nielegalne
        LD        A,L        ;Dzien
        CP        32H
        RET
;ZB_8 - Ustawienie TIMERA
; #B[MIN][.][UZ][=]
; Jesli UZ nielegane to wylaczenie TIMERA
ZB_8:
        CALL        EXPRW        ;Cyfry dziesietne
        defb        20H
        POP        BC        ;C - UZ
        POP        HL        ;L - Czas w MIN.
        CALL        LEGUZ        ;UZ - legalne ?
        JR        NC,WYLTIM ;Wylacz.TIMER
        LD        H,L        ;Czas
        LD        L,C        ;UZ
        LD        (TIMUZ),HL ;Ustaw.TIMERA
        LD        HL,STBUD ;Zobacz Z3:
        SET        2,(HL)        ;Wlaczenie TIMERA
        RET
WYLTIM:        LD        HL,STBUD ;Zobacz Z3:
        RES 2,(HL)        ;Wylacz TIMER
        RET
;ZC_8-zabronienie/zezwolenie przerwan
;   Zezwolenie z inicjacja pozytywki
;   Ustawienie wartosci potencjometru
;#C[0][=] -zabronienie przerwan.Wyl.pozyt.
;#C[1][=] -zezwolenie przerw. Inic.pozytywki
;#C[2][=] -inicjacja portu uzytkownika
;#C[POTENC][=] -ustaw.wwartosci potencjometru
ZC_8:
        DEC        C        ;Jeden parametr
        CALL        EXPR
        defb        20H
        POP        BC
        LD        A,C        ;Pobrany parametr
        CP        3
        JR        NC,POTEN ;Inny niz 0,1,2
        CP        2
        JR        Z,PORTUZ ;Ustaw.portu
        OR        A        ;Tylko 0 albo 1
        JR        NZ,INPO
        DI
PRUZ:        LD        A,1        ;Str.145 w MIK04
        OUT        (CONTR2),A ;Wylacz.pozyt.
        RET
;Inicjacja pozytywki. Odblokow.przerwan
;Sprawdzenie poprawnosci TMEL i TGRA
INPO:        PUSH        HL
        PUSH        DE        ;Ochrona HL,DE
        LD        HL,(TMELX)
        LD        DE,(TGRAX)
        CALL        INITP
        POP        DE
        POP        HL
        RET
POTEN:        LD        (POTENC),A ;Wartosc potenc.
        RET
;Ustawienie portu uzytkownika
PORTUZ:        LD        A,KONF2
        OUT        (CONTR2),A
        JR        PRUZ
;ZD -testowanie pozytywki
;#D[NR.MELOD.][.][ILOSC POWT.][=]
; Klaw.4 -przyspieszanie (gdy jest CTC)
; Klaw.5 -zwalnianie (gdy jest CTC)
;     Wyswietlanie aktualnego TEMPA
;#D[NR.MELOD.][.][FF][=]-efekty swietlne
ZD_8:
        CALL        EXPR
        defb        20H
        POP        BC        ;C-Ilosc powtorz.
        POP        HL        ;L-Nr.melodii
        LD        H,C        ;Ilosc powt.
        LD        (TGRAZ),HL
        CALL        INPO        ;Inicj.pozyt.
        LD        A,0FFH
        LD        (TGRAZ+2),A ;Koniec TGRAZ
        INC        C        ;Czy C=0FFH ?
        JR        Z,EFSW        ;Efekty swietlne
;Wygrywanie melodii z wyswietlaniem TEMPA
;Dziala tylko gdy jest Z80A CTC
ZD1:        LD        HL,TEMPO
        LD        A,(HL)        ;Aktualne TEMPO
        RST        LBYTE
        defb        20H
        CALL        SZYBKO        ;Modyfikac.TEMPA
        JR        ZD1
;Odgrywanie melodii z efektami swietlnymi
;EFSW - efekty swietlne
;WEJ: DE - adres poczatku bloku
;     BC - dlugosc bloku
;Znaczenie bitow STBUD. Zobacz etyk. Z3:
; b4=1 - efekty swietlne w negatywie
; b4=0 - efekty swietlne w pozytywie
; b5=1 - byla zmiana nuty
; b5=0 - nie bylo zmiany nuty
EFSW:
        LD        DE,0        ;Poczatek programu
FE1:        LD        HL,TEMPO
        CALL        SZYBKO        ;Szybkosc zmian
        LD        A,(DE)  ;Dana do wyswietl.
        CALL        WYSWA        ;Wyswietl. rej. A
        LD        HL,STBUD
        BIT        5,(HL)        ;Czy byla zmiana
        JR        Z,FE1        ;Nie bylo zmiany
        RES        5,(HL)        ;Zerowanie b5
        INC        DE        ;Natepny bajt
        JR        FE1
;ZE -komputerowe sterowanie swiatlami
;#E[ADRSWX][.][DLSWX][=]
;[ADRSWX]-adres poczatku programu swiatel
;[DLSWX] -dlugosc programu swietlnego
;#E[PORT][.][0][=]-wylaczenie programu
;                  inicjacja portu
ZE_8:        CALL        EXPR        ;Pobr. 2 parametr.
        defb        40H
        POP        DE
        LD        (DLSWX),DE ;Dlugosc
        POP        HL        ;Adres poczatku
        LD        (ADRSWX),HL
        LD        C,L        ;[PORT]
        LD        HL,0
        LD        (DLSW),HL ;Zadanie zmiany
        LD        A,E
        OR        D        ;DLSWX=0 ?
        JR        NZ,OKDL
;Dlugosc=0. Inicjacja portu PA2
        LD        A,C
        OUT        (PA2),A
        RET
;Petla glowna programu swiatel
OKDL:        LD        HL,TEMPO
;Blokada przerwan poniewaz dane do portu PA2
;wpisywane sa rowniez z poziomu przerw. INT!
        CALL        SZYBKO        ;Sterowanie
        DI
        LD        HL,(ADRSW)
        DEC        HL        ;(HL)-bajt wyswietl.
        LD        A,(HL)
        CALL        WYSWA        ;Wysw. rej. A
        EI                ;Odblokowanie przerw.
        JR        OKDL
;Sterowanie szybkoscia
; (HL)=TEMPO dla Z80A CTC
; (HL+1)=TEMPOS - tempo przemiatania
;                 programu swiatel
SZYBKO:        LD        A,(SLCI)
        OR        A
        RET        NZ
        LD        A,(POTENC) ;Potencometr
        LD        (SLCI),A
        CALL        CSTS
        CP        10H        ;Klawisz "G" ?
        JP        Z,CA88        ;Powrot do CA88
SZYB1:        CP        6        ;0-5 -legalne
        RET        NC        ;Klaw.nielegalny
        PUSH        HL        ;Ochrona HL
        PUSH        DE        ;Ochrona DE
        LD        HL,TABX        ;Tabl.rozejsc
        LD        E,A        ;Nr.klawisza
        LD        D,0
        ADD        HL,DE
        ADD        HL,DE
        LD        A,(HL)        ;Starszy bajt
        INC        HL
        LD        H,(HL)        ;Mlodszy bajt
        LD        L,A
        POP        DE        ;Odtworzenie DE
        EX        (SP),HL ;HL=TEMPO
        RET                ;Wej.do proced.
TABX:
        defw        KL0        ;Klawisz 0
        defw        KL1        ;Klawisz 1
        defw        KL2
        defw        KL3
        defw        KL4
        defw        KL5
KL0:
        INC        HL        ;TEMPOS
        LD        A,(HL)
        DEC        A        ;Czy (HL)=1
        RET        Z        ;Tak!
        DEC        (HL)
        RET
KL1:
        INC        HL        ;TEPMOS
        LD        A,(HL)
        INC        A        ;TEMPOS=0FFH ?
        RET        Z        ;Tak!
        INC        (HL)
        RET
KL2:
        LD        HL,STBUD
        RES        4,(HL)        ;Pozytyw
        RET
KL3:
        LD        HL,STBUD
        SET        4,(HL)        ;Negatyw
        RET
KL4:
        LD        A,(HL)        ;TEMPO
        DEC        A        ;Czy (HL)=1
        RET        Z        ;Tak!
        DEC        (HL)        ;TEMPO
        RET
KL5:
        LD        A,(HL)        ;TEMPO
        INC        A        ;Czy TEMPO=0FFH ?
        RET        Z        ;Tak!
        INC        (HL)
        RET
;WYSWA -wyswietlenie zawart. rej. A
WYSWA:
        PUSH        HL
        PUSH        BC        ;Ochrona rej.
        LD        B,8        ;Licznik bitow
        LD        HL,CYF0        ;Str.149 w MIK05
;Wyswietlenie na port PA2 uzytkownika
        LD        C,A        ;Ochrona A
        LD        A,(STBUD)
        BIT        4,A
        LD        A,C        ;Odtworzenie A
        JR        NZ,NEGA        ;Negatyw
NSPX:        OUT        (PA2),A
NSP:        RRA
NSP1:        JR        NC,NASP
        LD        (HL),63H ;Kod kwadratu
NSP2:        INC        HL        ;Nastepna cyfra
        DJNZ        NSP
        POP        BC
        POP        HL        ;Odtworzenie rej.
        RET
NASP:        LD        (HL),0        ;Spacja
        JR        NSP2
NEGA:        CPL
        JR        NSPX
;
;Obsluga tablicy zal/wyl TZAL
;
OBTZAL:        CALL        TTZAL        ;TZAL istnieje ?
        RET        NZ        ;Nie istnieje
;HL wskazuje FE lub FF
OTA1:        DEC        HL
        CALL        PDAT        ;Koniec TZAL ?
        RET        C        ;Koniec
        CALL        PORDAT        ;Porown. DAT
        JR        NZ,OTA1 ;Daty rozne
OTA2:        INC        HL
;HL - wskazuje UZ lub FE lub FF
        LD        A,0FFH
        CP        (HL)
        RET        Z        ;Koniec TZAL
        DEC        A        ;A=FE
        CP        (HL)
        JR        Z,OTA1
        CALL        PORGO        ;Porown.GODZ
        JR        NZ,OTA2 ;GODZ rozne
        CALL        SETUZ        ;Wlacz UZ
        JR        OTA2
;Porownanie dat z TZLAZ z rzeczywist.
;Wej: (HL)=FE
;WYJ:    Z=1 daty zgodne
;       HL - wskazuje MIESIACE
PORDAT:        INC        HL
        LD        DE,(DNIM) ;Str.149 w 05
        LD        A,(HL)        ;DNI w TZAL
        INC        HL
        OR        A
        JR        Z,PDT1
        CP        E        ;Porown.DNI
        RET        NZ        ;Rozne
        LD        A,(HL)         ;MIES w TZAZ
        CP        D        ;Porown.MIES
        RET
PDT1:        LD        A,(HL)        ;MIES
        OR        A
        RET
;Porownanie godzin
;Wej: HL - wskazuje UZ
;Wyj: HL - wskazuje GODZ
;     Z=1 - godziny zgodne
PORGO:        INC        HL        ;MIN
        LD        DE,(MIN) ;Str.149 w 05
        LD        A,(HL)        ;MIN w TZAL
        INC        HL        ;Wsk.GODZ
        CP        E        ;Porown.MIN
        RET        NZ        ;Rozne
        LD        A,(HL)  ;GODZ w TZAL
        CP        D        ;Porown.GODZ
        RET
;Wlaczenie urzadzenia w/g UZ
;Wej,Wyj: HL - wskazuje GODZ w TZAL
SETUZ:
        DEC        HL
        DEC        HL
        LD        C,(HL)        ;UZ
        CALL        LEGUZ        ;UZ legalne ?
        INC        HL
        INC        HL        ;Odtworz. HL
        RET        NC        ;UZ nielegalne
SETUZ1:        LD        A,C        ;UZ
        AND        0FH
        LD        B,A
        LD        A,C        ;UZ
        RLA
        RLA
        RLA
        RLA                ;CY=UZ/b4
        LD        A,B
        RLA                ;Str.145 w MIK04
        OUT        (CONTR2),A ;Wlacz.UZ
        RET
;Badanie legalnosci parametru ZU
;b7-b4 = {0,1} - parametry legalne
;b3-b0 = {1,2,3,4,5} - param. legalne
;wyj: CY=1 parametr UZ LEGALNY
;     CY=0 parametr UZ NIELEGALNY
LEGUZ:        LD        A,C
        AND        0F0H
        JR        Z,DOBA
        CP        10H
        JR        Z,DOBA
        OR        A
        RET                ;CY=0 Error
DOBA:        LD        A,C
        AND        0FH
        RET        Z        ;Error
        CP        6        ;CY=0 Error
        RET                ;CY=1 Dobrze
;Obsluga TIMERA
TIMER:
        LD        HL,STBUD ;Zobacz Z3:
        BIT        2,(HL)
        RET        Z        ;TIMER wylaczony
        LD        A,(TIMERX) ;Czas TIMERA
        OR        A
        RET        NZ
;Koniec odmierzania czasu
        RES        2,(HL)        ;Zerow.TIMERA
        LD        A,(TIMUZ) ;UZ-TIMERA
        LD        C,A
        JR        SETUZ1
;Obsluga notatnika
NOTAT:        LD        HL,STBUD ;Zobacz Z3:
        BIT        3,(HL)
        RET        Z        ;Notatnik wylacz.
;Sprawdzenie zgodnosci dat
        LD        DE,(DNIM) ;Str.149 w MIK05
        LD        HL,(NOTATX) ;MIES/DNI notat.
        OR        A        ;CY=0
        SBC        HL,DE
        RET        NZ        ;Niezgodnosc DAT
        LD        HL,STBUD ;Zobacz Z3:
        RES        3,(HL) ;Zerowanie NOTATNIKA
        LD        C,49H        ;Kod 3 kresek
        POP        AF        ;Likwid. RET
        JP        SETW1        ;Wlacz.kreski
;.COMMENT%
;**************************************
;**** Obsluga przerwania pozytywki ****
;**************************************
;%
;*******     S T A R    **************
STAR:
        PUSH        AF
        PUSH        HL
        PUSH        DE        ;Ochrona rej.
        CALL        SWIAT        ;Obsluga swiatel
        PUSH        BC
;Sprawdzenie poprawnosci TMEL i TGRA
        LD        HL,(TMELX)
        LD        A,(HL)
        CP        0AAH        ;Poczatek TMEL
        JR        NZ,WYJ        ;Blad w TMEL
        LD        HL,(TGRAX)
        LD        A,(HL)
        CP        0AAH        ;Poczatek TGRA
        JR        NZ,WYJ        ;Blad w TGRA
;Obsluga budzika 2
        CALL        CZBUD        ;Czy czas budz.
        JR        NZ,OBTGRA ;Nie czas
;Czas budzenia - wlaczenie pozytywki
        LD        HL,TGRAY ;Podst.TGRA
        JR        INIM1 ;Inicj. melodii
OBTGRA:        LD        HL,(TGRAX) ;HL-adr.TGRA
        LD        DE,GODZ ;DE-adr.GODZ
;Przegladanie tablicy grania TGRA
; HL - wskazuje poczatek TGRA
; DE - wskazuje aktualna GODZ
STAR1:        INC        HL
        LD        A,(DE)        ;Aktualna GODZ
        CP        (HL)        ;Porown. GODZ
        JR        NZ,NAST ;Nastepna GODZ
        INC        HL
        DEC        DE        ;Wskazuje MIN
        LD        A,(DE)        ;Aktualne MIN
        CP        (HL)        ;Porown. MIN
        INC        DE        ;Odtworz. GODZ
        INC        HL        ;Wskaz.nr.melod
        JR        NZ,NAST        ;Nastepna GODZ
;GODZ/MIN zgadzaja sie !
;Inicjacja odgrywania melodii
; HL - wskazuje numer pierwszej melodii
INIM1:        LD        (LGRA),HL
        LD        A,1
        LD        (LICZ_8),A ;LICZ=1
        LD        HL,PRZEG ;Adr.procedury
PODINT:        LD        (INTU0),HL ;Inicjacja
WYJ:        POP        BC
        POP        DE
        POP        HL
        POP        AF        ;Odtworzen.rej.
        OUT        (RESI),A ;Kasow.zglosz.
        EI                ;Zezw.na przerw
        RETI        ;Koniec proced. STAR
;
NAST:        CALL        TEST_8        ;Czy koniec TGRA
        JR        NC,STAR1 ;Szukaj dalej
;Koniec tablicy grania TGRA
        LD        A,(TGRAZ+2)
        INC        A        ;Czy koniec TGRAZ
        JP        NZ,WYJ  ;TGRAZ nie istnie.
        LD        HL,TGRAZ
        JR        INIM1
;
;Szukanie AA lub FF w tablicy TGRA
;Wyj: Z=1 jest AA lub FF
;    CY=0 jest AA
;    CY=1 jest FF
TEST_8:
        LD        A,(HL)
        CP        0AAH        ;Czy AA ?
        RET        Z        ;Jest AA
        CP        0FFH        ;Czy FF ?
        SCF                ;Ust. CY=1
        RET        Z        ;Jest FF
        INC        HL
        LD        A,L
        OR        H        ;Czy HL=0 ?
        JR        NZ,TEST_8
ERPOZ:        DI                ;Blok.INT
        JP        ER88    ;Error w TGRA
;
;Badanie czy (HL)= FF lub AA
;Wyj: jak w TEST_8
TESTX:
        LD        A,(HL)
        CP        0AAH        ;Czy AA ?
        RET        Z
        CP        0FFH        ;Czy FF ?
        SCF
        RET
;
;**********   P R Z E G   ************
;
PRZEG:
        PUSH        AF
        PUSH        HL
        PUSH        DE
        PUSH        BC        ;Ochrona rej.
        LD        HL,(LGRA) ;Adr.nr.melod.
        CALL        TESTX        ;Czy koniec ?
        JR        Z,KONIEC ;Kon. grania
        LD        B,(HL)        ;nr.melodii
        EX        DE,HL
        LD        HL,(TMELX) ;Adr. TMEL
PRZE2:        INC        HL
        LD        A,(HL)        ;Nr.melodii
        CP        B        ;Czy zgodne ?
        INC        HL
        JR        Z,JESNR        ;Zgodne!
        CALL        TEST_8        ;Szuk.AA lub FF
        JR        C,KONIEC ;Kon.tab.TMEL
        JR        PRZE2        ;Szukaj dalej
;Znaleziono nr. melodii w tabl. TMEL
;HL - wskazuje TEMPO melodii
JESNR:        LD        A,(HL)
        LD        (TEMPO),A ;Schow.TEMPA
        INC        HL
; HL - adres pierwszej nuty znal. melod.
        LD        (LNUT),HL ;Zmienna
        LD        (PLNUT),HL ;Pamiec
        EX        DE,HL        ;HL-LGRA
        INC        HL        ;Wsk.ilosc powt.
        LD        A,(HL)        ;Ilosc powtorzen
        LD        (ILPOW),A ;Zapamietanie
        INC        HL
;HL - wskazuje numer nastepnej melodii
;     albo AA albo FF
        LD        (LGRA),HL ;Zapamietanie
        LD        HL,GRANIE ;Proced. GRANIE
        JP        PODINT
KONIEC:        LD        A,1        ;Str.145 w MIK04
        OUT        (CONTR2),A ;Wyl. pozyt.
        LD        HL,2000H ;Wart.opoznienia
        LD        (ILPOW),HL ;Dla proc.DEL
;Likwidacja tablicy TGRAZ
        XOR        A        ;A=0
        LD        (TGRAZ+2),A
        LD        HL,DEL_8        ;Adr.proc. DEL
        JP        PODINT        ;Podpiecie
;
;*************   D E L   ****************
;
DEL_8:        PUSH        AF
        PUSH        HL
        PUSH        DE
        PUSH        BC
        LD        HL,(ILPOW)
        DEC        HL
        LD        (ILPOW),HL
        LD        A,L
        OR        H        ;Czy HL=0 ?
        JR        Z,DELP2        ;ILPOW=0
        CALL        CSTS        ;Czy klaw.wcisn.?
        JR        NC,DELP3 ;Nie wcisniety
        CP        0EH        ;Klawisz "E"
        JR        Z,DELP2 ;Klawisz "E"
;Badanie czy czas budzenia
DELP3:        CALL        CZBUD
        JP        NZ,WYJ ;Nie czas
;Czas budzenia albo HL=0
;HL=0 Podpiecie procedury STAR
DELP2:        LD        HL,STAR        ;Adr.proced.
        JP        PODINT
;
;*********   G R A N I E   *************
;
GRANIE:        PUSH        AF
        PUSH        HL
        PUSH        DE        ;Ochrona rej.
        PUSH        BC
;Obsluga budzika 2
        CALL        CSTS        ;Klaw.wcisniety?
        JR        NC,KONBU ;Nie wcisniety
        CP        0FH        ;Czy klaw. "F"
        JR        NZ,KONBU ;Nie "F"
;Wcisnieto klawisz "F". Koniec grania !
        CALL        CZBUD        ;Czy czas grania
        JR        NZ,KONIEC ;Koniec grania
;Jest czas budzenia
        LD        A,(DRZEM2) ;Drzemka 2
        OR        A
        JR        Z,WYLBUD ;Wylacz budz.2
        LD        DE,(TBUDX2) ;Czas budzen.
        CALL        DODAJ_8         ;Dodanie czasow
        LD        (TBUDX2),DE ;Nowy czas
        JR        KONIEC        ;Koniec grania
;Wylaczenie budzika 2
WYLBUD:        LD        HL,STBUD ;Zobacz Z3:
        RES        1,(HL)        ;b1=BUDZ2
        JR        KONIEC
KONBU:        LD        HL,LICZ_8        ;Adr.licznika przer.
        DEC        (HL)
        JP        NZ,WYJ
        INC        (HL)        ;LICZ=1
;Wygrywanie kolejnej nuty
        LD        HL,(LNUT) ;Adr.nuty
        CALL        TESTX        ;Czy AA lub FF ?
        JR        NZ,GR2 ;Nast. nuta
;Koniec aktualnie wygrywanej melodii
        LD        A,(ILPOW)
        DEC        A        ;Czy powtorzyc ?
        LD        (ILPOW),A
        JR        Z,GR3        ;Nie powtarzac!
;Wymuszenie powtorzenia wygryw. melodii
;PLNUT - Pamiec. Adres pierwsz.nuty mel.
        LD        HL,(PLNUT)
        LD        (LNUT),HL ;Adr.pierw.nut
        JP        WYJ
;Podpiecie procedury PRZEG
GR3:        LD        HL,PRZEG ;Adr.proc.PRZEG
        JP        PODINT        ;Podpiecie
GR2:        CALL        WYLWAR        ;Wylicz nute
        LD        HL,(LNUT) ;Adr.nuty
        INC        HL        ;Wsk.dlugosc
        LD        E,(HL)        ;Dlug.nuty
        INC        HL        ;Nast.nuta
        LD        (LNUT),HL
;Ustawienie rzeczywist. dlugosci nuty
;Wej: E - tablicowa dlugosc nuty
;Wyj: (LICZ) - rzeczywista dlugosc nuty
WYDN:
        LD        HL,DLNUT
WYD1:        LD        A,(HL)        ;Dlug.tablicowa
        CP        0FFH        ;Czy koniec ?
        JR        Z,ERRN        ;Blad w kodowan.
        CP        E        ;Porown.dlug.
        INC        HL
        INC        HL         ;Adr.nast.nuty
        JR        NZ,WYD1 ;Szukaj dalej
        DEC        HL        ;Wskaz.dl.rzeczyw.
;Ustawienie tempa w ukladzie Z80A CTC
        LD        A,CCR0_8        ;CCR0_8
        OUT        (CHAN0),A ;Pkt.4.2 w MIK04
        LD        A,(TEMPO)
        OUT        (CHAN0),A ;Wpisanie TEMPA
;Wlaczenie pozytywki zobacz str145 w MIK04
        LD        A,0
        OUT        (CONTR2),A ;PC0=0
        LD        A,(HL)        ;Dlugosc rzeczyw.
        LD        HL,STBUD
        SET        5,(HL)        ;Zaznacz.zmiany
ERRN:        LD        (LICZ_8),A ;Ustawienie
;Koniec procedury WYDN
        JP        WYJ
;Wystawienie rzeczywistej wartosci nuty
WYLWAR:        LD        E,(HL)        ;Kod nuty
        LD        HL,TABNUT ;Tabl. nut
WYL1:        LD        A,(HL) ;Kod nuty z TAB
        INC        HL
        INC        HL
        CP        0FFH        ;Koniec TABNUT ?
        JR        Z,WYL2 ;Bledny kod nuty!
        CP        E        ;Porown.kodow
        JR        NZ,WYL1 ;Szukaj dalej
WYL2:        DEC        HL        ;Wskaz.kod.rzeczyw.
        LD        A,7FH        ;CCR2-pkt.4.2 w 04
        OUT        (CHAN2),A ;Tryb LICZNIK
        LD        A,(HL)        ;Stala TC2
        OUT        (PB2),A        ;Kod rzeczywisty
        OR        A
        JR        NZ,WYL3
        INC        A
WYL3:        OUT        (CHAN2),A ;TC2 dla CTC
        RET
;CZBUD - badanie czy czas budzenia
;Wyj: Z=1 - jest czas budzenia
;     Z=0 - budzik wylaczony lub
;           nie czas budzenia
CZBUD:
        LD        A,(STBUD) ;Zobacz Z3:
        AND        2
        JR        Z,CZB1        ;BUDZ2 wylaczony
;Badanie czy czas budzenia dla BUDZIKA2
        LD        HL,(MIN) ;Czas rzeczywist.
        LD        DE,(TBUDX2) ;Czas budzenia
        LD        A,L
        XOR        E
        RET        NZ        ;Czasy rozne
        LD        A,H
        XOR        D
        RET
CZB1:        DEC        A        ;Z=0 Budz wyl.
        RET
;SWIAT -sterowanie swiatlami
;Zmienia: HL,DE,AF
SWIAT:
        LD        HL,LICZS ;Adr.LICZS
        DEC        (HL)
        RET        NZ
        LD        A,(TEMPOS) ;Tempo swiatel
        LD        (HL),A        ;Inicjac.LICZS
        LD        HL,(DLSW) ;Licz.dlugosci
        LD        A,L
        OR        H
        JR        NZ,SWIAT1
;Biezaca dlugosc DLSW=0 !
        LD        HL,(ADRSWX) ;Pamiec
        LD        (ADRSW),HL ;Inicj.ADRSW
        LD        HL,(DLSWX) ;Pamiec dlug.
        LD        (DLSW),HL ;Dlug.biezaca
        LD        A,L
        OR        H
        RET        Z        ;Pamiec=0
SWIAT1:        LD        DE,(ADRSW) ;Adr.biezacy
        LD        A,(STBUD) ;Zobacz Z3:
        BIT        4,A        ;Czy pozytyw ?
        LD        A,(DE)        ;Do wyswietlenia
        JR        NZ,NEGAT ;Wyswietl.negatyw
SWIA:        OUT        (PA2),A ;Wyslanie danej
        INC        DE        ;Adr.biezacy
        LD        (ADRSW),DE
        DEC        HL        ;Dlugosc biezaca
        LD        (DLSW),HL
;Inicjacja ukladu Z80A CTC
        LD        A,CCR0_8        ;Tryb licznik
        OUT        (CHAN0),A
        LD        A,(TEMPO) ;Aktualne TEMPO
        OUT        (CHAN0),A
        RET
NEGAT:        CPL                ;Negacja A
        JR        SWIA
;.COMMENT%
;***************************************
;**** PROGRAM EDYTORA TABLICY TZAL  ****
;***************************************
;%
Z8:
        CALL        TTZAL        ;Czy TZAL istnieje
        JR        Z,Z81        ;Istnieje
        CALL        INITT        ;Inicjacja TZAL
Z81:        CALL        TTZAL        ;Czy TZAL zapisana
        JR        NC,Z82        ;TZAL zapisana
;Tablica TZAL pusta
Z90:        LD        C,48H        ;Kod "="
        CALL        RESW        ;Zerowanie wyswietl.
        CALL        EXPRM        ;Miesiac/dzien
        EX        DE,HL        ;DE-miesiac/dzien
        JR        C,DALX1        ;Parametry legalne
;Parametry nielegalne
        CALL        NIELP        ;Komunikat o bledzie
        JR        Z90        ;Pob.nowy parametr
DALX1:        LD        C,0FEH        ;Pocz. opisu dnia
        LD        HL,(TZALX) ;Adr. poczatku TZAL
DAL:        CALL        PDAT        ;Szukanie FE lub FF
        JR        C,WSTAWX ;Koniec TZAL
        INC        HL
        INC        HL        ;Wskazuje MIESIAC
        LD        A,D
        CP        (HL)        ;Porownanie miesiecy
        JR        C,WST        ;Wstaw date
        JR        NZ,DAL        ;Szukaj dalej
        DEC        HL        ;Wskazuje DZIEN
        LD        A,E
        CP        (HL)        ;Porownanie DNI
        JR        C,WST
        JR        NZ,DAL
        DEC        HL        ;Wskazuje FE
;Deklarowana DATA juz istnieje !!
Z82:        CALL        WYSDAT        ;Wyswietlenie DATY
        CALL        CIP        ;Czek. na wcisniecie
        CP        0EH
        JR        NZ,Z83        ;Inny niz 'E'
;Wcisnieto klawisz "E"
        CALL        PDAT        ;Szukanie nast. DATY
        JR        C,Z81        ;Koniec TZAL
        JR        Z82        ;Nastepna DATA
;Poszukiwanie bajtu 0FEH opisujacego DZIEN
WST:        DEC        HL
        LD        A,0FEH
        CP        (HL)
        JR        NZ,WST
;Wstawienie rejestrow C,E,D do TZAL
WSTAWX: CALL        WSTAW
        JR        Z82
Z83:        CP        0DH        ;Czy klawisz "D"
        JR        Z,Z90        ;Pobranie nowej DATY
        CP        0CH        ;Czy klawisz "C"
        JR        NZ,Z84        ;Klawisz "F"
;Wcisnieto klawisz "C" - kasowanie DATY
        PUSH        HL        ;Ochrona HL
        CALL        PDAT
;HL - wskazuje FE lub FF
        POP        DE
        PUSH        DE        ;Adres poczatku
WS2:        LD        A,(HL)
        LD        (DE),A        ;Przepisanie danej
        INC        DE
        INC        HL
        CP        0FFH        ;Czy koniec TZAL
        JR        NZ,WS2        ;Nie koniec
        POP        HL        ;Odtworzenie HL
        LD        A,(HL)
        CP        0FFH        ;Czy koniec TZAL
        JP        Z,Z8        ;Koniec TZAL
        JR        Z82        ;Wyswietlenie DATY
;Wcisnieto klawisz "F"
Z84:        PUSH        HL        ;Ochrona HL
        INC        HL
        INC        HL
        INC        HL
        CALL        PDAT1        ;Czy FE lub FF
        JP        NZ,ZG82        ;Inny niz FE lub FF
;Brak UZ/MIN/GODZ
        LD        C,5CH        ;Kod kwadratu
        CALL        RESW        ;Kasow. wyswietl.
        RST        CLR
        defb        17H        ;Kasowanie "d"
WS4:        CALL        CIP        ;Pobranie znaku
        CP        0FH
        JR        Z,WS4        ;Klawisz "F"
        CP        0CH
        JR        Z,WS4        ;Klawisz "C"
        CP        0DH
        POP        HL        ;Odtworzenie HL
        JR        NZ,Z82        ;Wcisnieto klaw. "E"
;Wcisnieto klawisz "d"
;Pobranie parametrow UZ/MIN/GODZ
WS5:        PUSH        HL        ;Ochrona HL
WSX1:        LD        C,5CH        ;Kod kwadratu
        CALL        RESW        ;Zerowanie wysw.
        CALL        EXPRB        ;GODZ/MIN/UZ
        EX        DE,HL        ;DE-GODZ/MIN
        JR        NC,WSX2        ;GODZ/MIN-nielegal.
        CALL        LEGUZ        ;C-UZ legalne ?
        JR        C,WSX        ;Parametry legalne
;Parametry GODZ/MIN/UZ nielegalne
WSX2:        CALL        NIELP        ;Komunikat o bledzie
        JR        WSX1        ;Pobran.nowego param
WSX:        POP        HL        ;Odtworzenie HL
        PUSH        HL        ;Ochrona HL
        INC        HL
        INC        HL
        INC        HL
DALT:        CALL        PDAT1        ;Czy FE lub FF
        JR        Z,WSTAWY ;FE lub FF
;Wpisanie pobranych parametrow do TZAL
        INC        HL
        INC        HL        ;Wskazuje GODZ
;Szukanie miejsca na wpisanie
        LD        A,D
        CP        (HL)        ;Porownanie GODZ
        JR        C,WX2        ;Wpisanie
        JR        NZ,DAL1 ;Nastepna GODZ
        DEC        HL        ;Wskazuje MIN
        LD        A,E
        CP        (HL)        ;Porownabie MIN
        JR        C,WX1        ;Wpisanie
        JR        NZ,DAL2        ;Nastepna GODZ
        DEC        HL        ;Wskazuje UZ
        LD        A,(HL)
        AND        0FH        ;Zerow. bitow B7-B4
        LD        B,A
        LD        A,C
        AND        0FH
        CP        B
        JR        C,WSTAWY ;Wpisanie
        JR        NZ,DAL3 ;Szukaj dalej
;Deklarowane parametry GODZ/MIN/UZ juz
;istnieja w TZAL !!!
;(SP) - wskazuje FE
;  HL - wskazuje UZ
ZG82:        CALL        WYSGO        ;Wysw. GODZ/MIN/UZ
        CALL        CIP        ;Pobranie znaku
        CP        0FH        ;Czy klawisz "F"
        JR        NZ,ZG83        ;Inny niz "F"
;Wcisnieto klawisz "F"
        INC        HL
        INC        HL
        INC        HL        ;Nastepne parametry
DRX1:        CALL        PDAT1        ;Czy FE lub FF
        JR        NZ,ZG82 ;Wysw. nast. parametr.
        POP        HL        ;Wskazuje "FE"
        JP        Z84        ;Wysw.od poczatku
ZG83:        CP        0CH        ;Czy "C"
        JR        NZ,ZG84        ;Inny niz "C"
;Wcisnieto klawisz "C" - kasowanie 3 parametrow
        LD        D,H
        LD        E,L        ;Przepisanie HL do DE
        INC        DE
        INC        DE
        INC        DE
        PUSH        HL        ;Ochrona HL
DRX:        LD        A,(DE)
        LD        (HL),A        ;Przepisanie
        INC        HL
        INC        DE
        CP        0FFH
        JR        NZ,DRX
        POP        HL        ;Odtworzenie HL
        JR        DRX1        ;Wysw. nastepne param.
ZG84:        CP        0DH        ;Czy klawisz "D"
        JR        NZ,ZG85
;Wcisnieto klawisz "d"
        POP        HL        ;Wskazuje FE
        JP        WS5
;Wcisnieto klawisz "E"
ZG85:        POP        HL        ;Wskazuje FE
        JP        Z82
DAL3:        INC        HL
DAL2:        INC        HL
DAL1:        INC        HL
        JR        DALT        ;Dalsze poszukiwania
WX2:        DEC        HL
WX1:        DEC        HL
WSTAWY:        CALL        WSTAW        ;Wstawienie GODZ/MIN/UZ
        JR        ZG82        ;Wysw. nastepne param.
;Wstawienie do TZAL kolejno rej. C,E,D pocza-
;wszy od adresu wskazywanego przez HL
WSTAW:        PUSH        DE
        PUSH        BC
        PUSH        HL        ;Ochrona rejestrow
;Szukanie konca TZAL
        LD        A,0FFH
WS1:        CP        (HL)        ;Czy FF
        INC        HL
        JR        NZ,WS1
        DEC        HL        ;Wskazuje FF
        EX        DE,HL        ;DE-koniec TZAL
        POP        HL
        PUSH        HL        ;HL-aktualny wskaznik
;Wyliczenie dlugosci BC=DE-HL
        LD        A,E
        SUB        L
        LD        C,A
        LD        A,D
        SBC        A,H
        LD        B,A
        INC        BC        ;Dlugosc do przesunie.
        LD        L,E
        LD        H,D        ;HL-wskazuje FF
        INC        DE
        INC        DE
        INC        DE        ;Wskazuje (FF)+3
        LDDR                ;Rozsuniecie TZAL
        POP        HL
        POP        BC
        POP        DE        ;Odtworzenie rejestrow
        LD        (HL),C        ;Pierwszy parametr
        INC        HL
        LD        (HL),E        ;Drugi parametr
        INC        HL
        LD        (HL),D        ;Trzeci parametr
        DEC        HL
        DEC        HL        ;Odtworzenie HL
        RET
;Wyswietlenie DATY w/g aktualnego HL
WYSDAT:        LD        C,48H        ;Kod "="
        CALL        RESW
        RST        CLR        ;Kasowanie D
        defb        17H
        INC        HL
        INC        HL        ;MIES
        LD        A,(HL)
        RST        LBYTE        ;Wysw. MIESIACA
        defb        23H
        DEC        HL        ;Dzien
        LD        A,(HL)
        RST        LBYTE        ;Wysw. DNIA
        defb        20H
        DEC        HL        ;Odtworzenie HL
        RET
;Wyswietlenie czasu i rodzaju zalaczenia
;wedlug aktualnego HL
WYSGO:        LD        C,5CH        ;Kod kwadratu
        CALL        RESW
        JP        CZASR
;Pobieranie znakow wylacznie C,D,E,F
CIP:        CALL        CI
        CP        0CH
        JR        C,CIP
        CP        10H        ;Klawisz "G"?
        JP        Z,CA88
        JR        NC,CIP
        RET
;TTZAL - test tablicy TZAL
;WYJ: Z=0 tablica TZAL nie istnieje
;     Z=1 tablica TZAL istnieje
;    CY=1 HL-wskazuje 0FFH tj.koniec TZAL
;    HL - wskazuje drugi bajt tablicy TZAL
TTZAL:        LD        HL,(TZALX) ;Adres TZAL
        LD        A,(HL)
        CP        0AAH        ;Czy poczatek TZAL
        RET        NZ        ;Tzal nie istnieje
        INC        HL        ;Drugi bajt TZAL
        LD        A,0FFH
        CP        (HL)        ;Czy koniec TZAL
        SCF                ;CY=1 koniec TZAL
        RET        Z        ;Z=1 TZAL istnieje
        DEC        A        ;A=0FEH
        CP        (HL)
        RET                ;(HL)=0FEH
;PDAT - Szukanie FE lub FF poczawszy od
;aktualnego stanu rej. HL+1
;Wyj: CY=1 HL wskazuje 0FFH
;     CY=0 HL wskazuje 0FEH
PDAT:        INC        HL
        LD        A,(HL)
        CP        0FEH
        RET        Z
        CP        0FFH
        SCF                ;CY=1
        RET        Z
        JR        PDAT
;PDAT1 - Testowanie czy (HL)=FE lub FF
;Wyj: CY=1 HL wskazuje 0FFH
;     CY=0 HL wskazuje 0FEH
;      Z=0 HL wskazuje bajt inny niz FF,FE
PDAT1:        LD        A,0FFH
        CP        (HL)
        SCF
        RET        Z
        DEC        A
        CP        (HL)
        RET
;RESW - wyswietlenie komunikatu na wyswietl.
;Wej: C - znak do wyswiet. na pozycjach 12,15
RESW:        RST        CLR        ;Zerowanie wysw.
        defb        80H
        CALL        COM
        defb        12H
        CALL        COM
        defb        15H
        LD        C,0DH
        CALL        CO        ;Sygnaliz. pobierania
        defb        17H
        RET
;Inicjacja tablicy TZAL
INITT:        LD        HL,TZAL
        LD        (TZALX),HL
INITTX:        LD        (HL),0AAH ;Poczatek TZAL
        INC        HL
        LD        (HL),0FFH ;Koniec TZAL
        RET
;EXPRW - "identyczna" jak EXPR
;Zobacz str. 163 w MIK05
EXPRW:        RST        USPWYS        ;Ustawienie PWYS
EXPRW1:        CALL        PARAW1
        EX        (SP),HL
        PUSH        HL
        DEC        C
        JR        Z,EXP2_8
        JR        NC,EXPRW1
;Obsluga bledu lokalnego
EXP1_8:        PUSH        BC
        LD        C,8        ;Kod kreski
        CALL        COM1
        POP        BC
;Kasowanie ostatnio pobranej liczby
        POP        HL
        EX        (SP),HL        ;Kasowanie
        INC        C
        JR        EXPRW1
EXP2_8:        RET        C
        JR        EXP1_8
;PARAW1 - "identyczna" jak PARA1
;Zobacz str. 163 w MIK05
PARAW:        RST        USPWYS
PARAW1:        CALL        TIP1
        JR        Z,PARAW1
PARAX1:        LD        HL,0
PAR1_8:        PUSH        AF
        CP        0AH        ;Cyfra dziesietna
        JR        NC,PAR2_8
        POP        AF
        ADD        HL,HL
        ADD        HL,HL
        ADD        HL,HL
        ADD        HL,HL
        OR        L
        LD        L,A
PAR3_8:        CALL        TIP1
        JR        PAR1_8
PAR2_8:        POP        AF
        JR        NZ,PAR3_8
        PUSH        AF
        CALL        CLR1
        POP        AF
        RET
;TIP1 - jak TI1 lecz przepuszcza wylacznie
;cyfry dziesietne oraz CR i SPAC
;Zobacz str. 162 w MIK05
;Wcisniecie klaw. "G" powoduje powrot
;na poczatek zlecenie *88
TIP_8:        RST        USPWYS
TIP1:        PUSH        BC
TIR:        CALL        CI
        PUSH        AF        ;Ochrona AF
        LD        C,A
        JR        NZ,TIR1
;Wcisnieto CR lub SPAC
TIR2:        CALL        CO1
        POP        AF
        POP        BC
        RET
TIR1:        CP        0AH        ;cyfry dziesiet.
        JR        C,TIR2
        POP        AF
        JR        TIR        ;Ignorowanie litery
;NIELP-nielegalne parametry. Komun. o bled.
NIELP:        LD        HL,KOME        ;Adr.komunikatu
        CALL        PRINT
        defb        50H
;Realizacja opoznienia
        LD        HL,60000
NPX:    DEC        HL
        LD        A,L
        OR        H
        JR        NZ,NPX
        RET
KOME:   defb        79H,50H,50H ;Err
        defb        5CH,50H,0FFH ;or
;
;Tablica dlugosci NUT
;        defb (Kod tablicowy, Kod rzeczywisty)
;
;                        ;Kod tablicowy
DLNUT:        defb        64H,1        ;64
        defb        32H,2        ;32
        defb        16H,4        ;16
        defb         8H,8        ;8-Osemka
        defb         4H,16        ;4-Cwiartka
        defb         2H,32        ;2-Polnuta
        defb         1H,64        ;1-Cala nuta
        defb        36H,3*4        ;3*Szesnastka
        defb        38H,3*8        ;3*Osemka
        defb        34H,3*16 ;3*Cwiartka
        defb        31H,3*32 ;3*Polnuta
        defb        0FFH        ;Koniec tablicy
;Tablica wartosci NUT
;        defb (Kod tablicowy, Kod rzeczywisty)
;
TABNUT:        
;**** K O D   P R Z E R W Y  *************
        defb           0,0
;*********** OKTAWA nr.0 *****************
        defb        0A0H,0FFH        ;C0
        defb         0AH,0F1H        ;CIS0
        defb        0B0H,0E3H        ;H0,B0
;*********** OKTAWA nr.1 *****************
        defb        0C1H,0D7H        ;C1
        defb         1CH,0CBH        ;CIS1
        defb        0D1H,0C0H        ;D1
        defb         1DH,0B5H        ;DIS1
        defb        0E1H,0ABH        ;E1
        defb        0F1H,0A1H        ;F1
        defb         1FH,98H        ;FIS1
        defb         91H,90H        ;G1
        defb         19H,87H        ;GIS1
        defb        0A1H,80H        ;A1
        defb         1AH,78H        ;AIS1
        defb        0B1H,72H        ;H1,B1
;*********** OKTAWA nr.2 ****************
        defb        0C2H,6BH        ;C2
        defb         2CH,65H        ;CIS2
        defb        0D2H,5FH        ;D2
        defb         2DH,5AH        ;DIS2
        defb        0E2H,55H        ;E2
        defb        0F2H,50H        ;F2
        defb         2FH,4CH        ;FIS2
        defb         92H,47H        ;G2
        defb         29H,43H        ;GIS2
        defb        0A2H,3FH        ;A2
        defb         2AH,3CH        ;AIS2
        defb        0B2H,38H        ;H2,B2
;********** OKTAWA nr.3 ****************
        defb        0C3H,35H        ;C3
        defb         3CH,32H        ;CIS3
        defb        0D3H,2FH        ;D3
        defb         3DH,2DH        ;DIS3
        defb        0E3H,2AH        ;E3
        defb        0FFH,0FFH        ;KONIEC
;
;Tablica GRANIA dla budzika 2
;
TGRAY:  defb        1        ;Melod.nr.1
        defb        15        ;Powt.15 razy
        defb        0FFH        ;Koniec TGRAY
;.COMMENT%
;********************************************
;*       Dodatkowe zlecenie programu        *
;*             CA80 MONITOR                 *
;* #84 - czestosciomierz czasomierz         *
;* #85 - przegladanie i modyfikacja portow  *
;*       wejscia/wyjscia                    *
;* #86 - porownywanie obszarow pamieci      *
;* #87 - kasowanie rozkazu EI w procedurze  *
;*       EXIT/FF99 str.147 w MIK05          *
;* #88 - wejscie do CA88 MONITOR            *
;* #8E - obsulga transmisji szeregowej      *
;* #8F - wejscie do programow uzytkownika   *
;*       dla pamieci RAM typu MIK96         *
;*                                          *
;********************************************
;********************************************
;***  CZESTOSCIOMIERZ / CZASOMIERZ  *********
;********************************************
;********************************************
;Po wejsciu do programu *83 nacisnac
;klawisz:
;0 - czestosciomierz z ukladem Z80A CTC
;1 - czasomierz z ukladem Z80A CTC
;2 - czestosciomierz bez ukladu Z80A CTC
;3 - czasomierz bez ukladu Z80A CTC
;Klawisze funkcyjne czestosciomierza z Z80A CTC
;C - okres mierzenia = 10 sek
;D - okres mierzenia =  1 sek
;E - okres mierzenia = 0.1 sek
;Klawisz funkcyjny dla dowolnej z aplikacji:
;G - powrot do poczatku programu

CZEST:
        RST        CLR        ;Zerowanie wyswietlacza
        defb        80H
        LD        C,40H        ;Kod kreski (R23 w MIK05B)
        CALL        COM        ;Wyswietlenie kreski
        defb        17H        ;Na najstarszej cyfrze
;Inicjacja portu uzytkownika (rys 3.13 w MIK04)
        LD        A,92H        ;PC-wyj PA,PB-wejscie
        OUT        (CONTR2),A
        LD        A,1        ;rys 3.19 w MIK04
        OUT        (CONTR2),A ;Zerowanie czestosc.
;Inicjacja ukladu przerwan
        LD        HL,PRZERW ;Adres procedury
        LD        (INTU0),HL ;Bez ukladu CTC
        LD        (INTU3),HL ;Z ukladem CTC
;Inicjacja stalych TC dla czestosciom. z Z80A CTC
        LD        A,250        ;Stala TC dla LICZNIKA 0
        LD        (TCA0),A
        LD        A,1        ;Stala TC dla LICZNIKA 1
        LD        (TC1_8),A
        CALL        CI
        PUSH        AF        ;Ochrona AF
        RST        CLR        ;Zerowanie wyswietlacza
        defb        80H
        LD        C,0
        CALL        CO        ;Wyswietlenie '0'
        defb        10H
        POP        AF        ;Odtworzenie AF
        CP        4       ;Dlugosc tab. rozejsc
        JR        NC,CZEST ;Inny niz 0-3
        LD        HL,CZEST
        PUSH        HL        ;Pseudo CALL
        LD        HL,TABRX ;Adres tablicy rozejsc
        LD        D,0
        LD        E,A
        ADD        HL,DE
        ADD        HL,DE        ;HL=HL+2*DE
        LD        A,(HL)        ;mlodszy bajt adresu
        INC        HL
        LD        H,(HL)        ;Starszy bajt adresu
        LD        L,A
        OUT        (RESI),A ;Kasowanie zgloszenia
        EI                ;Zezwolenie na przerw.
        JP        (HL)        ;Skok do programu
TABRX:  defw        CZES        ;0-Czestosciom. z CTC
        defw        CZASX        ;1-Czasomierz z CTC
        defw        CZES1        ;2-Czestosciom. bez CTC
        defw        CZAS1        ;3-Czasomierz bez CTC
LTABRX:        EQU        ($-TABRX)/2 ;Dlugosc TABR
;**********************************************
;** Czestosciomierz z ukladem Z80A CTC   ******
;**********************************************
CZES:        CALL        RESL        ;zerowanie czestosciom.
        CALL        LICZ0        ;inicjacja CHAN0 i 1
        XOR        A        ;rys 3.19 w MIK04 (A=0)
        OUT        (CONTR2),A ;Wylaczenie zerowania
CZESA:        IN        A,(PB2)
        RLA                ;CY=D7
        JR        NC,CZESA ;0czekiwanie na '1'
;Inicjacja licznika 1 (pkt 4.2 w MIK04)
        LD        A,57H
        OUT        (CHAN1),A ;CCR
        LD        A,(TC1_8)
        OUT        (CHAN1),A ;Stala TC
CZES4:        CALL        CSTS        ;Czy klawisz wcisniety
        JR        NC,CZES3 ;Nie wcisniety
        CP        GKLAW        ;Klawisz 'G'
        RET        Z        ;Powrot do CZEST
        SUB        0CH
        JR        Z,KLAWC        ;Klawisz C
        DEC        A
        JR        Z,KLAWD        ;Klawisz D
        DEC        A
        JR        Z,KLAWE        ;Klawisz E
;Inny klawisz (ignorowanie)
CZES3:        IN        A,(PB2)
        RLA                ;CY=D7
        JR        C,CZES4        ;Oczekiwanie na '0'
        CALL        POBRL        ;Pobranie wyn. do DEHL
        CALL        RESL        ;Zerowanie czestosc.
        CALL        CONWER        ;Konwersja na kod BCD
        CALL        WYSBUF        ;Wyswietlenie bufora
        JP        CZES        ;Nastepny pomiar
KLAWC:        LD        A,250        ;Okres = 10sek
        LD        (TCA0),A
        LD        A,10
        LD        (TC1_8),A
        JP        CZES
KLAWD:        LD        A,250        ;Okres = 1sek
KLAWD1:        LD        (TCA0),A
        LD        A,1
        LD        (TC1_8),A
        JP        CZES
KLAWE:        LD        A,25        ;Okres = 0,1sek
        JR        KLAWD1
;Zerowanie czestosciomierza
;CCR,TC - zobacz rys 4.1 w MIK04
RESL:        LD        A,1
        OUT        (CONTR2),A ;Wlaczenie zerowania
        LD        A,47H        ;Tryb LICZNIK
        OUT        (CHAN2),A ;CCR2
        XOR        A        ;MODULO256
        OUT        (CHAN2),A ;TC2
        LD        A,0C7H        ;CCR3
        OUT        (CHAN3),A ;Wlaczenie przerwan
        XOR        A        ;MODULO256
        OUT        (CHAN3),A ;TC3
        PUSH        HL        ;Ochrona HL
        LD        HL,0
        LD        (LICZP),HL ;Zerowanie licz. przer.
        POP        HL
        RET
;Inicjacja licznikow 0 i 1
LICZ0:        LD        A,57H        ;Tryb LICZNIK
        OUT        (CHAN0),A ;CCR0_8
        LD        A,(TCA0)        ;MODULO250 lub 25
        OUT        (CHAN0),A ;Stala TC
        LD        A,57H        ;Tryb LICZNIK
        OUT        (CHAN1),A ;CCR1
        LD        A,1        ;Stala TC1_8=1
        OUT        (CHAN1),A
        RET
;Pobranie wyniku do DEHL
POBRL:        IN        A,(PA2)
        AND        3FH        ;Zerowanie D7 i D6
        LD        L,A
        IN        A,(CHAN2)
        CALL        FORMA        ;Obliczenie negacji
        LD        H,A
        IN        A,(CHAN3)
        CALL        FORMA        ;Obliczenie negacji
        LD        E,A
        LD        A,(LICZP)
        LD        D,A
;Formowanie rejestrow DE i HL
;Likwidacja 'luki' na bitach D7 i D6 w rej. L
        LD        A,H
        RRCA
        RRCA
        AND        0C0H
        OR        L        ;Dobicie D7 i D6
        LD        L,A
        LD        A,H
        RRCA
        RRCA
        AND        3FH        ;Luka na D7 i D6
        LD        H,A
POBX:        LD        A,E
        RRCA
        RRCA
        AND        0C0H
        OR        H        ;Likwidacja luki w H
        LD        H,A
        LD        A,E
        RRCA
        RRCA
        AND        3FH        ;Luka na D7 i D6
        LD        E,A
        LD        A,D
        RRCA
        RRCA
        AND        0C0H
        OR        E        ;Likwidacja luki w E
        LD        E,A
        LD        A,D
        RRCA
        RRCA
        AND        3FH
        LD        D,A
        RET
;Obliczenie negacji (Z80A CTC liczy do tylu !)
FORMA:  OR        A
        RET        Z
        NEG
        RET
;Konwersja DEHL na postac dziesietna w BUF
CONWER:
        CALL        ZERB        ;Zerowanie bufora BUF
        LD        B,255;-1
CON1:   CALL        RDEHL        ;Rotowanie DEHL w prawo
        INC        B
        CALL        C,KONW8        ;Gdy CY=1
        LD        A,B
        CP        27
        JR        C,CON1
        RET
;KONW8 - dodanie aktualnej wagi do BUFORA
;WE: B - numer kolejny wagi
KONW8:
        LD        A,B
        EXX                ;Wymiana DE,HL,BC
        LD        E,A
        LD        D,0
        LD        HL,TAB        ;Tablica z wagami
        ADD       HL,DE
        ADD       HL,DE
        ADD       HL,DE
        ADD       HL,DE        ;HL=HL+4*DE
        LD        DE,BUF        ;Adres bufora
        LD        B,4        ;Licznik
KON1:   LD        A,(DE)
        ADC        A,(HL)
        DAA
        LD        (DE),A        ;Chowanie wyniku
        INC        DE
        INC        HL
        DJNZ        KON1
        EXX
        RET
;Zerowanie bufora BUF
ZERB:   PUSH        HL
        LD        HL,BUF
        LD        B,4
        XOR        A        ;A=0
ZERX1:  LD        (HL),A
        INC        HL
        DJNZ        ZERX1
        POP        HL
        RET
;Rotowanie DEHL o 1 w prawo
RDEHL:  LD        A,D
        OR        A        ;CY=0
        RRA
        LD        D,A
        LD        A,E
        RRA
        LD        E,A
        LD        A,H
        RRA
        LD        H,A
        LD        A,L
        RRA
        LD        L,A
        RET                ;CY-najmlodszy bit DEHL
;WYSBUF - wyswietlenie bufora BUF
WYSBUF:
        LD        A,(TCA0)
        CP        25        ;Okres mierzenia =0.1sek
        CALL        Z,PBUF        ;Przesuniecie bufora
        CALL        WYSB        ;Wyswietlenie bufora
        LD        A,(TC1_8)
        CP        10        ;Okres mierzenia =10sek
        RET        NZ        ;Okres mierzenia =1sek
        LD        A,(BWYS+1) ;Ok. mierz. =10sek
        OR        80H        ;Dobicie kropki
        LD        (BWYS+1),A
        RET
;Przesuniecie bufora BUF o jedna cyfre w lewo
PBUF:        LD        HL,(BUF)
        XOR        A
        LD        B,4
PBU1:   ADD        HL,HL
        ADC        A,A
        DJNZ        PBU1
        LD        (BUF),HL
        LD        HL,(BUF+2) ;Cztery starsze cyfry
        ADD        HL,HL
        ADD        HL,HL
        ADD        HL,HL
        ADD        HL,HL
        OR        L
        LD        L,A
        LD        (BUF+2),HL
        RET
;Wyswietlenie BUF z zerowaniem nic nie znacz. 0
WYSB:     LD        C,0        ;Maskownica zer
WYSBB:    LD        B,4        ;Licznik BUF
        LD        DE,BWYS+8 ;Najstarsza cyfra + 1
        LD        HL,BUF+3 ;Koniec BUF
WSA1:   DEC        DE
        LD        A,(HL)
        RRA
        RRA
        RRA
        RRA
        CALL        COA        ;Zamiana B3-B0 na cyf.
        LD        (DE),A
        DEC        DE
        LD        A,(HL)
        CALL        COA        ;Zam. na kod siedmioseg.
        LD        (DE),A
        DEC        HL
        DJNZ        WSA1
;Wyswietlenie najmniej znaczacej cyfry
        INC        HL
        LD        A,(HL)
        LD        C,1        ;Wylaczenie maskowania
        CALL        COA
        LD        (DE),A
        RET
;Zamiana bitow B3-B0 rejestru A na kod siedmio-
;segmentowy cyfry szesnastkowej
;TSIED:   EQU        318H        ;Zobacz str 156 w MIK05
COA:     PUSH        HL        ;Ochrona HL
        LD        HL,TSIED
        AND        0FH        ;Cyfra szesnastkowa
        ADD        A,L
        LD        L,A
        LD        A,(HL)        ;Pobr. kodu siedmioseg.
        POP        HL
        CP        3FH        ;Kod sied. cyfry 0
        CALL        NZ,WYLM        ;Wylaczenie maskowania
        INC        C
        DEC        C
        RET        NZ        ;Maskowanie wylaczone
        XOR        A        ;Zamiana na spacje
        RET
WYLM:   LD        C,1        ;Wylaczenie maskowania
        RET
;Obsluga przerwania
;******************
PRZERW: PUSH        HL        ;Ochrona HL
        LD        HL,(LICZP)
        INC        HL        ;Zwiekszenie licznika
        LD        (LICZP),HL
        OUT        (RESI),A ;Kasowanie zgloszenia
        POP        HL        ;Odtworzenie HL
        EI                ;Zezwolenie na przerw.
        RETI                ;Powrot z przerwania
;Tablica wag 27 cyfrowej liczby BINARNEJ
TAB:    defb        1,0,0,0
        defb        2,0,0,0
        defb        4,0,0,0
        defb        8,0,0,0
        defb        16H,0,0,0
        defb        32H,0,0,0
        defb        64H,0,0,0
        defb        28H,1,0,0
        defb        56H,2,0,0
        defb        12H,5,0,0
        defb        24H,10H,0,0
        defb        48H,20H,0,0
        defb        96H,40H,0,0
        defb        92H,81H,0,0
        defb        84H,63H,1,0
        defb        68H,27H,3,0
        defb        36H,55H,6,0
        defb        72H,10H,13H,0
        defb        44H,21H,26H,0
        defb        88H,42H,52H,0
        defb        76H,85H,04H,1
        defb        52H,71H,09H,2
        defb        04H,43H,19H,4
        defb        08H,86H,38H,8
        defb        16H,72H,77H,16H
        defb        32H,44H,55H,33H
        defb        64H,88H,10H,67H
;******************************************
;* REALIZACJA CZESTOSCIOMIERZA BEZ CTC  ***
;******************************************
CZES1:  LD        HL,0
        LD        (LICZP),HL ;Zerowanie licznika
        XOR        A
        OUT        (CONTR2),A ;Wlaczenie zliczania
;Czekanie na narastajace zbocze U3/9
CZE2:   IN        A,(PB2)
        RLA                ;CY=D7
        JR        NC,CZE2
;Czekanie na opadajace zbocze U3/9
CZE3:   CALL        CSTS        ;Czy klaw. wcisniety
        JR        NC,CZE4        ;Nie wcisniety
        CP        GKLAW        ;Klawisz 'G'
        RET        Z        ;Powrot do CZEST
CZE4:    IN        A,(PB2)
        RLA                ;CY=D7
        JR        C,CZE3
        CALL        POB        ;Pobr. wyniku do DEHL
        LD        A,1
        OUT        (CONTR2),A ;Zerowanie czestosc.
        CALL        CONWER        ;Konwersja na BCD
        CALL        WYSB        ;Wyswietlenie BUF
        JR        CZES1          ;Nastepny pomiar
;POB - pobranie wyniku zliczania do DEHL
POB:    LD        HL,(LICZP)
        EX        DE,HL        ;Pobr. LICZ do DE
        IN        A,(PA2)        ;Najmlodszy bajt
        LD        L,A
        IN        A,(PB2)
        AND        3FH        ;Zerowanie D7 i D6
        LD        H,A
        CALL        POBX        ;Formowanie rej. DEHL
        RET
;********************************************
;***  Czasomierz z ukladem Z80A CTC  ********
;********************************************
CZASX:        CALL        RESL        ;Zerowanie licznikow
        XOR        A
        OUT        (CONTR2),A ;Wylaczenie zerowania
CZA1:        CALL        POBRL        ;Pobranie wyniku do DEHL
        CALL        CONWER        ;Konwersja na kod BCD
        CALL        WYSBA        ;Wyswietlenie bufora
        CALL        CSTS        ;Czy klawisz wcisniety
        JR        NC,CZA1 ;Nie wcisniety
        CP        GKLAW        ;Klawisz 'G'
        JR        NZ,CZASX ;Inny niz 'G'
        RET                ;Powrot do CZEST
;Wyswietlenie BUF z zerami na poczatku
WYSBA:        LD        C,1        ;Wymusza wysw. zer
        CALL        WYSBB
;Dobicie kropki na 6 cyfrze wyswietlacza
        LD        A,(BWYS+6)
        OR        80H        ;Dobicie kropki
        LD        (BWYS+6),A
        RET
;**********************************************
;***  Czasomierz bez ukladu Z80A CTC   ********
;**********************************************
CZAS1:        CALL        RESL        ;Zerowanie czasomierza
        XOR        A
        OUT        (CONTR2),A ;Wylaczenie zerowania
CZAX:        CALL        POB        ;Pobranie wyniku do DEHL
        CALL        CONWER ;Konwersja na kod BCD
        CALL        WYSBA        ;Wyswietlenie bufora
        CALL        CSTS        ;Czy klawisz wcisniety
        JR        NC,CZAX ;Nie wcisniety
        CP        GKLAW        ;Klawisz 'G'
        JR        NZ,CZAS1 ;Zerowanie czasomierza
        RET                ;Powrot do CZEST
;*********************************
; *85 - przegladanie i modyfikacja
;       portow wejscia/wyjscia
;*********************************
M85:
        LD        HL,KOMUN ;5[--]...
        CALL        PRINT
        defb        80H
        CALL        PARAM        ;Pobr. adresu portu
        defb        24H
        LD        D,L        ;Ochrona adr. portu
        PUSH        AF        ;Ochrona AF
        LD        A,D        ;Adres portu
        RST        LBYTE
        defb        24H
        POP        AF
        JR        NC,M8E        ;Wcisnieto SPAC
M8B:        LD        C,D        ;Wcisnieto CR
        IN        A,(C)
        RST        LBYTE
        defb        20H
        CALL        CSTS        ;Czy klaw. wcisniety
        JR        NC,M8B        ;Nie wcisniety
        CP        10H
        JR        Z,M85        ;Klawisz "G"
        CP        11H        ;Czy SPAC
        JR        NZ,M8B        ;Klaw. inny niz SPAC
;Wcisnieto klawisz SPAC
M8D:        LD        C,D        ;Adres portu
        IN        A,(C)        ;Pobranie danej
        CALL        FORHL        ;4 starsze bity
        LD        E,A        ;Ochrona A
        RST        LADR
        defb        44H
        LD        A,E        ;Odtworzenie A
        CALL        FORHL        ;4 mlodsze bity
        RST        LADR        ;Wyswietlenie bitow
        defb        40H
        CALL        CSTS        ;Klawisz wcisniety ?
        JR        NC,M8D        ;Nie wcisniety
        CP        10H        ;Klawisz "G"
        JR        Z,M85        ;Klawisz "G"
        CP        12H        ;Klawisz CR
        JR        NZ,M8D        ;Inny niz CR
;Wcisnieto klawisz CR
        LD        HL,KOMUN
        CALL        PRINT        ;5[--]...
        defb        80H
        LD        A,D        ;Adres portu
        RST        LBYTE        ;Wyswietl. adresu
        defb        24H
        JR        M8B
;Wysylanie danych na port wyjsciowy
M8E:        RST        CLR
        defb        20H
        LD        C,40H        ;Kreska
        CALL        COM
        defb        20H
        RST        TI1        ;Pobr. pierw. znaku
        CP        10H        ;Klawisz "G"
        JR        Z,M85        ;Klawisz G
        JR        NC,M8E        ;Inny niz heksadecym.
        CALL        PARA1        ;Pobr. dalszych cyfr
        JR        NC,M8E        ;Klawisz SPAC
        LD        C,D        ;Adres portu
        OUT        (C),L        ;Wyslanie danej
        JR        M8E
;Zapisanie 4 starszych bitow rej. A
; w kodzie BCD do rejestrow HL
FORHL:        LD        B,4        ;Licznik przesuniec
M8C:        ADD        HL,HL
        ADD        HL,HL
        ADD        HL,HL
        ADD        A,A        ;Przesun. w lewo
        ADC        HL,HL
        DJNZ        M8C
        RET
;KOMUNIKAT
KOMUN:  defb        6DH,39H,8,8,0FH,0,0,0
        defb        0FFH        ;5[--]...
;****************************************
; *86[ADR1][SPAC][ADR2][SPAC][ADR3][CR]
;Zlecenie porownuje obszar <ADR1,ADR2>
;z obszarem rozpoczyn. sie od adresu ADR3
;****************************************
M86:
        LD        C,3        ;Pobr. 3 parametrow
        CALL        EXPR
        defb        40H
        POP        BC        ;ADR3
        POP        DE        ;ADR2
        POP        HL        ;ADR1
POW:    LD        A,(BC)
        CP        (HL)        ;Porownanie bajtow
        JR        NZ,WYSW1_8 ;Wyswietl komunikat
POW1:    INC        BC
        CALL        HILO
        JR        NC,POW        ;Nastepne bajty
        RET                ;Koniec porownywania
WYSW1_8:        PUSH        BC        ;Ochrona BC
        RST        LADR        ;Wysw. ADR1+N
        defb        43H
        LD        A,(HL)        ;Pobranie (ADR1+N)
        RST        LBYTE
        defb        20H
        CALL        CI        ;Czekanie na wcisnie.
        POP        BC        ;Odtworzenie BC
        JR        NC,POW1        ;Inny niz CR
        PUSH        BC        ;ADR3+N
        EX        (SP),HL        ;HL=ADR3+N
        RST        LADR        ;Wysw. ADR3+N
        defb        43H
        LD        A,(HL)        ;Pobranie (ADR3+N)
        RST        LBYTE
        defb        20H
        CALL        CI        ;Czek. na wcisn.
        EX        (SP),HL        ;HL=ADR1+N
        POP        BC        ;ADR3+N
        JR        C,WYSW1_8        ;Gdy wcisnieto CR
        JR        POW1        ;Inny niz CR
;***************************************
;M87-kasowanie rozkazu EI w proced. EXIT
;***************************************
M87:
        RST        TI1        ;Czek.na wcis.klaw.
        JP        NC,ERROR2 ;Inny niz CR
        XOR        A        ;A=0
        LD        (0FFA7H),A ;Str.147 w MIK05
        RET
;*****************************************
;  Przesylanie danych kanalem szeregowym
;    ZX Spectrum - CA80
;    Procedura odbiorcza dla CA80
;ODCZYT_8 - odczytuje z ZX Spectrum kolejno:
;    HL - adres ladowania bloku danych
;    BC        - dlugosc bloku danych
;*****************************************
;WEJ: PA1 - DANE
;     PA0 - STROB
;        .LIST
ODCZYT_8:
        LD        A,9BH        ;PA,PB,PC-wejsciowe
        OUT        (CONTR2),A ;Str.140 w MIK04
        RST        CLR
        defb        80H
        LD        A,40H        ;Kod kreski
        LD        (CYF0+7),A ;Str.149 w MIK05
        CALL        RBYTE        ;Pobr.pierwsz.bajtu
        LD        L,A        ;Mlodszy bajt adresu
        CALL        RBYTE        ;Starszy bajt adresu
        LD        H,A        ;HL-adres ladowania
        CALL        RBYTE
        LD        C,A
        CALL        RBYTE
        LD        B,A        ;BC-dlugosc bloku
;Pobieranie danych
ODCZ1:  CALL        RBYTE        ;Pobranie danej
        LD        (HL),A        ;Wpis do pamieci
        INC        HL        ;Nastepny adres
        DEC        BC        ;dlugosc bloku
        LD        A,C
        OR        B        ;Czy dlugosc=0 ?
        JR        NZ,ODCZ1 ;Nast.bajt
        JR        ODCZYT_8        ;Koniec bloku
;RBYTE-pobranie jednego bajtu do rej. A
RBYTE:
        LD        D,8        ;Licznik bitow
RB1_8:
;Czekanie na opadajace zbocze STROBU
STROB:        IN        A,(PA2)
        RRA                ;CY=STROB
        JR        C,STROB
;Czekanie na narastajace zbocze STROBU
STR1:        IN        A,(PA2)
        RRA                ;CY=STROB
        JR        NC,STR1
;Kompletowanie bajtu w rej. E
        LD        A,5CH        ;Kod kwadratu
        LD        (CYF0+7),A ;Wyswietlenie
        IN        A,(PA2)
        RRA
        RRA                ;CY=DANA
        LD        A,E
        RRA                ;b7=DANA
        LD        E,A
        DEC        D
        JR        NZ,RB1_8        ;Pob.nast.bit
        LD        A,E        ;Pobrany bajt
        RET
;**************************************
;Wajscie do programu uzytkownika dziala "identycznie" jak #G lecz od
;adr.wejscia i pulapek odejmuje 400H.
;Zlecenie to przydatne jest wylacznie w przypadku zastosowania dwoch modulow
;pamieci RAM typu MIK96.  Porownaj str.27 w MIK08
;**************************************
;GO4:        equ 04A9 ; blad w -> EQU        4A8H        ;Str.28 w MIK08
;TRA1:        EQU        496H        ;Str.27 w MIK08
MF_8:  defs 50,#FF
;MF_8:     POP        AF        ;Likwid.adr.powrot.
;        RST        CLR        ;Ustawienie PWYS
;        defb        40H
;        RST        TI1
;        LD        DE,400H
;        JR        Z,GOA_8        ;Wcis.CR lub SPAC
;        CALL        PARA1        ;Pobr.adr.wejscia
;        PUSH        AF        ;Ochrona AF
;        OR        A        ;CY=0
;        SBC        HL,DE        ;HL=HL-400H
;        POP        AF        ;Odtworzenie AF
;        LD        (PLOC-1),HL ;Str.147 w 05
;GOA_8:        JP        C,GO4        ;Wcisnieto CR
;Pobranie 1 lub 2 pulapek
;GO1_8:        LD        C,40H        ;Kod kreski
;        CALL        COM
;        defb        14H
;        LD        B,2        ;Max.2 pulapki
;PU2_8:        CALL        PARAM        ;Pobranie pulapki
;        defb        40H
;        PUSH        AF        ;Ochrona AF
;        OR        A        ;CY=0
;        SBC        HL,DE        ;HL=HL-400H
;        POP        AF        ;Odtworzenie AF
;        PUSH        HL        ;Schowanie pulapki
;        DEC        B
;        JP        C,TRA1        ;CR-zastaw pulapke
;        JR        NZ,PU2_8        ;Pobierz nast.pulap.
;        JP        ERROR2

;*** Firmowa tablica melodii TMEL *** 
  ;1E6B 
TMEL:        defb        0AAH        ;Poczatek
        defb        1        ;Nr. melodii
        defb        TC0_8        ;TEMPO
;Dla Elizy   L.v.Beethoven
;        defb    (NUTA,DLUGOSC)
        defb        0E2H,8H
        defb         2DH,8H
;
        defb        0E2H,8H
        defb         2DH,8H
        defb        0E2H,8H
        defb        0B1H,8H
        defb        0D2H,8H
        defb        0C2H,8H
;
        defb        0A1H,4H
        defb           0,8H
        defb        0C1H,8H
        defb        0E1H,8H
        defb        0A1H,8H
;
        defb        0B1H,4H
        defb           0,8H
        defb        0E1H,8H
        defb         19H,8H
        defb        0B1H,8H
;
        defb        0C2H,4H
        defb           0,8H
        defb        0E1H,8H
        defb        0E2H,8H
        defb         2DH,8H
;
        defb        0E2H,8H
        defb         2DH,8H
        defb        0E2H,8H
        defb        0B1H,8H
        defb        0D2H,8H
        defb        0C2H,8H
;
        defb        0A1H,4H
        defb           0,8H
        defb        0C1H,8H
        defb        0E1H,8H
        defb        0A1H,8H
;
        defb        0B1H,4H
        defb           0,8H
        defb        0E1H,8H
        defb        0C2H,8H
        defb        0B1H,8H
;
        defb        0A1H,4H
        defb           0,4
;**********************************
        defb        0AAH        ;Poczatek
        defb        2        ;Nr. melodii
        defb        TC0_8        ;TEMPO
;Marsz Torreadora   G.Bizet
;        defb   (NUTA,DLUGOSC)
        defb        0C2H,4
        defb        0D2H,8
        defb        0C2H,8
        defb        0A1H,4
        defb           0,64H
        defb        0A1H,4
;
        defb         1AH,64H
        defb        0A1H,8
        defb         91H,8
        defb        0A1H,8
        defb         1AH,8
        defb        0A1H,38H
        defb           0,8
;
        defb         1AH,4
        defb         91H,8
        defb        0C2H,8
        defb        0A1H,38H
        defb           0,8
;
        defb        0F1H,4
        defb        0D1H,8
        defb         91H,8
        defb        0C1H,38H
        defb           0,1
;*****************************************
        defb        0AAH        ;Poczatek
        defb        3        ;Nr. melodii
        defb        TC0_8        ;TEMPO
;Jezioro Labedzie    P.Czajkowski
;        defb  (NUTA,DLUGOSC)
;
        defb        0E2H,2
        defb        0A1H,8
        defb        0B1H,8
        defb        0C2H,8
        defb        0D2H,8
;
        defb        0E2H,38H
        defb        0C2H,8
        defb        0E2H,38H
        defb        0C2H,8
;
        defb        0E2H,38H
        defb        0A1H,8
        defb        0C2H,8
        defb        0A1H,8
        defb        0F1H,8
        defb        0C2H,8
;
        defb        0A1H,2
        defb        0A1H,8
        defb        0D2H,8
        defb        0C2H,8
        defb        0B1H,8
;
        defb        0E2H,2
        defb        0A1H,8
        defb        0B1H,8
        defb        0C2H,8
        defb        0D2H,8
;
        defb        0E2H,38H
        defb        0C2H,8
        defb        0E2H,38H
        defb        0C2H,8
;
        defb        0E2H,38H
        defb        0A1H,8
        defb        0C2H,8
        defb        0A1H,8
        defb        0F1H,8
        defb        0C2H,8
;
        defb        0A1H,34H
        defb           0,1
;************************************
        defb        0AAH        ;Poczatek
        defb        4        ;Nr. melodii
        defb        TC0_8        ;TEMPO
; Bolero   M.Ravel
;        defb   (NUTA,DLUGOSC)
;
        defb        0C2H,34H
        defb        0B1H,8H
        defb        0C2H,8H
        defb        0D2H,8H
        defb        0C2H,8H
        defb        0B1H,8H
        defb        0A1H,8H
;
        defb        0C2H,4
        defb           0,64H
        defb        0C2H,8H
        defb        0A1H,8H
        defb        0C2H,34H
        defb        0B1H,8H
        defb        0C2H,8H
;
        defb        0A1H,8H
        defb         91H,8H
        defb        0E1H,8H
        defb        0F1H,8H
        defb         91H,34H
;
        defb         91H,8H
        defb        0A1H,8H
        defb        0B1H,8H
        defb        0A1H,8H
        defb         91H,8H
        defb        0F1H,8H
        defb        0E1H,8H
        defb        0D1H,8H
;
        defb        0E1H,8H
        defb        0D1H,8H
        defb        0C1H,2
        defb           0,64H
        defb        0C1H,8H
        defb        0D1H,8H
        defb        0E1H,4
        defb        0F1H,4
        defb        0D1H,2
        defb           0,1
;**********************************
        defb        0AAH        ;Poczatek
        defb        5        ;Nr. melodii
        defb        TC0_8+9        ;TEMPO
; Rota    F.Nowowiejski
;        defb  (NUTA,DLUGOSC)
;
        defb        0E1H,4
        defb        0A1H,8
        defb        0B1H,8
        defb        0C2H,4
        defb        0A1H,4
;
        defb        0B1H,4
        defb         19H,4
        defb        0A1H,2
;
        defb        0E1H,4
        defb        0A1H,8
        defb        0B1H,8
        defb        0C2H,4
        defb        0D2H,4
;
        defb        0E2H,2
        defb        0D2H,2
        defb         91H,4
        defb        0C2H,8
        defb        0D2H,8
        defb        0E2H,4
        defb        0D2H,4
;
        defb        0C2H,4
        defb        0B1H,4
        defb        0A1H,2
;
        defb           0,64H
        defb        0A1H,4
        defb        0D2H,8
        defb        0E2H,8
        defb        0F2H,4
        defb        0D2H,4
;
        defb        0C2H,2
        defb        0B1H,2
        defb           0,1
        defb        0FFH  ;Koniec TMEL
;***********************************
;*** Firmowa tablica grania TGRA ***
;***********************************
TGRA:
        defb        0AAH
        defb        12H,0        ;GODZ 12.00
        defb        5,1        ;Melod.5
        defb        3,1        ;Melod.3
        defb        0AAH
        defb        16H,0        ;GODZ 16.00
        defb        4,1        ;Melod.4
        defb        0AAH
        defb        17H,0        ;GODZ 17.00
        defb        1,2        ;Melod.1
        defb        0AAH
        defb        18H,0        ;GODZ 18.00
        defb        2,1        ;Melod.2
        defb        1,2        ;Melod.1
        defb        0AAH
        defb        19H,0        ;GODZ 19.00
        defb        3,1        ;Melod.3
        defb        4,1        ;Melod.4
        defb        0AAH
        defb        20H,0        ;GODZ 20.00
        defb        2,1        ;Melod.2
        defb        4,1        ;Melod.4
        defb        0AAH
        defb        21H,0        ;GODZ 21.00
        defb        1,2        ;Melod.1
        defb        0AAH
        defb        22H,0        ;GODZ 22.00
        defb        5,1        ;Melod.5
        defb        0FFH        ;Koniec TGRA
  ; #### suma kontrolna 0-1FFF 8E66h /19.03.2021

  ; tu WPISZ SWOJ PROGRAM !!!




