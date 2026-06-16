create table Budynek(
    nazwa varchar2(50) primary key,
    typ_budynku varchar2(50) not null,
    pojemnosc number(6) not null
);
create table Zwierze(
    nr_przyjecia number(6) generated always as identity primary key,
    data_przyjecia DATE not null,
    rok_urodzenia number(4) not null,
    gatunek varchar2(50) not null, 
    rasa varchar2(50) not null,
    status varchar2(50) not null,
    plec varchar2(20) not null,
    mikrochip varchar2(50),
    wielkosc varchar2(20) not null,
    waga number(6,2) not null,
    kolor varchar2(50) not null,
    uwagi varchar2(100)
);
create table Osoba(
    email varchar2(50) primary key,
    imie varchar2(50) not null,
    nazwisko varchar2(50) not null,
    nr_telefonu number(15) not null
);
create table Przydzial_do_budynku(
    od DATE not null,
    do DATE,
    nazwa_budynku varchar2(50) references 
        Budynek(nazwa)
        not null,
    email_osoby varchar2(50) references 
        Osoba(email)
        not null,
    primary key(od, nazwa_budynku, email_osoby)
);
create table Boks(
    nr_boksu varchar2(5) primary key,
    pojemnosc number(6) not null,
    nazwa_budynku varchar2(50) not null references
        Budynek(nazwa)
);
create table Alokacja(
    od DATE not null,
    do DATE,
    numer_boksu varchar2(5) references
        Boks(nr_boksu)
        not null,
    numer_przyjecia number(6) references
        Zwierze(nr_przyjecia)
        not null,
    primary key(od, numer_boksu, numer_przyjecia)
);
create table Wizyta_spoleczna(
    data DATE not null,
    typ_spotkania varchar2(50) not null,
    nr_zwierzecia number(6) references Zwierze(nr_przyjecia),
    email_osoby varchar2(50) references 
        Osoba(email)
        not null,
    primary key(data, email_osoby)
);
create table Adopcja(
    nr_umowy number(6) generated always as identity primary key,
    nr_przyjecia number(6) not null,
    email varchar2(50) not null,
    data DATE not null,
    oplata number(6,2) not null,
    uwagi varchar2(100),
    foreign key(email) references Osoba(email),
    foreign key(nr_przyjecia) references Zwierze(nr_przyjecia)
);
CREATE TABLE Wizyta_medyczna (
    data DATE not null,
    typ_wizyty varchar2(50) not null,
    koszt number(6,2),
    numer_przyjecia number(6) not null references zwierze(nr_przyjecia),
    email_osoby varchar2(50) not null references osoba(email),
    primary key(data, numer_przyjecia, email_osoby)
);
create table Rola_osoby(
    rola varchar2(50),
    od DATE,
    do DATE,
    email_osoby varchar2(50) references 
        Osoba(email)
        not null,
    primary key(rola, od, email_osoby)
);

create index idx_zwierze_status        on zwierze(status);
create index idx_zwierze_gatunek       on zwierze(gatunek);
create index idx_zwierze_rasa          on zwierze(rasa);
create index idx_zwierze_data_przyj    on zwierze(data_przyjecia);
create unique index idx_zwierze_mikrochip on zwierze(mikrochip);

create index idx_osoba_nazw_imie       on osoba(nazwisko, imie);

create index idx_boks_nazwa_budynku    on boks(nazwa_budynku);

create index idx_alokacja_nr_boksu     on alokacja(numer_boksu);
create index idx_alokacja_n_przyjecia  on alokacja(numer_przyjecia); 
create index idx_alokacja_okres        on alokacja(od, do);

create index idx_przydz_budynek        on przydzial_do_budynku(nazwa_budynku);
create index idx_przydz_email_osoby    on przydzial_do_budynku(email_osoby);
create index idx_przydz_okres          on przydzial_do_budynku(od, do);

create index idx_rola_osoby_email      on rola_osoby(email_osoby);
create index idx_rola_osoby_rola       on rola_osoby(rola);

create index idx_adopcja_n_przyjecia   on adopcja(nr_przyjecia);
create index idx_adopcja_email         on adopcja(email);
create index idx_adopcja_data          on adopcja(data);

create index idx_wm_n_przyjecia        on wizyta_medyczna(numer_przyjecia); 
create index idx_wm_email_osoby        on wizyta_medyczna(email_osoby);
create index idx_wm_data               on wizyta_medyczna(data);

create index idx_ws_n_zwierzecia       on wizyta_spoleczna(nr_zwierzecia);
create index idx_ws_email_osoby        on wizyta_spoleczna(email_osoby);
create index idx_ws_data               on wizyta_spoleczna(data);

