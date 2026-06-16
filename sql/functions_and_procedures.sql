CREATE OR REPLACE FUNCTION wiek_zwierzecia(
    p_nr_przyjecia IN NUMBER
) RETURN NUMBER 
IS
    v_rok_urodzenia NUMBER(4);
    v_wiek NUMBER;
BEGIN
    SELECT rok_urodzenia 
    INTO v_rok_urodzenia
    FROM Zwierze
    WHERE nr_przyjecia = p_nr_przyjecia;

    v_wiek := EXTRACT(YEAR FROM SYSDATE) - v_rok_urodzenia;

    RETURN v_wiek;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL; 
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20002, 'Błąd przy obliczaniu wieku: ' || SQLERRM);
END;
/
CREATE OR REPLACE PROCEDURE adopcja_zwierzecia(
    p_nr_przyjecia IN NUMBER,
    p_email_osoby  IN VARCHAR2,
    p_oplata       IN NUMBER,
    p_uwagi        IN VARCHAR2
) 
IS
BEGIN
    INSERT INTO Adopcja (nr_przyjecia, email, data, oplata, uwagi)
    VALUES (p_nr_przyjecia, p_email_osoby, SYSDATE, p_oplata, p_uwagi);

    UPDATE Zwierze
    SET status = 'ADOPTOWANY'
    WHERE nr_przyjecia = p_nr_przyjecia;

    UPDATE Alokacja
        SET do = SYSDATE
        WHERE numer_przyjecia = p_nr_przyjecia
            AND do IS NULL;

    DBMS_OUTPUT.PUT_LINE('Zarejestrowano adopcję dla zwierzęcia numer: ' || p_nr_przyjecia);

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20005, 'Błąd: ' || SQLERRM);
END;
/