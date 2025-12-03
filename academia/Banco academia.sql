CREATE DATABASE ACADEMIA;
use ACADEMIA;

CREATE TABLE ALUNOS (
    Matricula       Int(11) NOT NULL,
    Nome            Varchar(40) NOT NULL,
    Data_Nascimento Date NOT NULL,
    Idade           Int(4) NOT NULL,
    CPF             Varchar(14),
    RG_Identidade   Varchar(20),
    Nome_Pai        Varchar(40) NOT NULL,
    Nome_Mae        Varchar(50) NOT NULL,
    Endereco        Varchar(40) NOT NULL,
    Numero          Int(4) NOT NULL,
    Bairro          Varchar(40) NOT NULL,
    Cidade          Varchar(30) NOT NULL,
    Estado          Char(2) NOT NULL,
    Telefone        Varchar(30),
    Celular         Varchar(30),
    Chamaprof       Varchar(30),
    Alergia         Varchar(30),
    Grupo_Sangue    Varchar(5),
    Doador          Int(4),
    PRIMARY KEY (Matricula)
);

CREATE TABLE PROFESSORES (
    Codigo          Int(4) NOT NULL,
    Nome            Varchar(40) NOT NULL,
    Data_Nascimento Date NOT NULL,
    Idade           Int(4) NOT NULL,
    CPF             Varchar(14) NOT NULL,
    RG_Identidade   Varchar(20) NOT NULL,
    CTPS            Varchar(30) NOT NULL,
    Graduacao       Varchar(50) NOT NULL,
    Estado_Civil    Varchar(20) NOT NULL,
    Endereco        Varchar(50) NOT NULL,
    Numero          Int(4) NOT NULL,
    Bairro          Varchar(30) NOT NULL,
    Cidade          Varchar(30) NOT NULL,
    Estado          Char(2) NOT NULL,
    PRIMARY KEY (Codigo)
);

CREATE TABLE TURMAS (
    Codigo_Turma   Int(4) NOT NULL,
    Descricao      Varchar(30) NOT NULL,
    Grau           Int(4) NOT NULL,
    Serie          Int(4) NOT NULL,
    Turno          Char(1) NOT NULL,
    PRIMARY KEY (Codigo_Turma)
);

CREATE TABLE MATRICULAS (
    Mat_Aluno      Int(11) NOT NULL,
    Cod_Turma      Int(4) NOT NULL,
    Valor          Float(9,2) NOT NULL,
    Data           Date NOT NULL,
    PRIMARY KEY (Mat_Aluno, Cod_Turma),
    FOREIGN KEY (Mat_Aluno) REFERENCES ALUNOS(Matricula),
    FOREIGN KEY (Cod_Turma) REFERENCES TURMAS(Codigo_Turma)
);

CREATE TABLE ALOCACOES (
    Codigo_Professor_Aloca Int(4) NOT NULL,
    Codigo_Turma_Aloca     Int(4) NOT NULL,
    PRIMARY KEY (Codigo_Professor_Aloca, Codigo_Turma_Aloca),
    FOREIGN KEY (Codigo_Professor_Aloca) REFERENCES PROFESSORES(Codigo),
    FOREIGN KEY (Codigo_Turma_Aloca) REFERENCES TURMAS(Codigo_Turma)
);
