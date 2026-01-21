CD (
    Codigo_CD INT PRIMARY KEY,
    Nome_CD VARCHAR(100),
    Preco_Venda DECIMAL(10,2),
    Data_Lancamento DATE,
    Estilo VARCHAR(50),
    Vendas INT,
    Codigo_Gravadora INT FOREIGN KEY REFERENCES GRAVADORA(Codigo_Gravadora),
    CD_Indicado INT FOREIGN KEY REFERENCES CD(Codigo_CD),
    Codigo_Categoria INT FOREIGN KEY REFERENCES CD_CATEGORIA(Codigo_Categoria)
)
MUSICA (
    Codigo_Musica INT PRIMARY KEY,
    Nome_Musica VARCHAR(100),
    Duracao TIME
)AUTOR (
    Codigo_Autor INT PRIMARY KEY,
    Nome_Autor VARCHAR(100)
)
CD_CATEGORIA (
    Codigo_Categoria INT PRIMARY KEY,
    Menor_Preco DECIMAL(10,2),
    Maior_Preco DECIMAL(10,2)
)FAIXA (
    Codigo_CD INT FOREIGN KEY REFERENCES CD(Codigo_CD),
    Codigo_Musica INT FOREIGN KEY REFERENCES MUSICA(Codigo_Musica),
    Numero_Faixa INT,
    PRIMARY KEY (Codigo_CD, Codigo_Musica)
)
MUSICA_AUTOR (
    Codigo_Musica INT FOREIGN KEY REFERENCES MUSICA(Codigo_Musica),
    Codigo_Autor INT FOREIGN KEY REFERENCES AUTOR(Codigo_Autor),
    PRIMARY KEY (Codigo_Musica, Codigo_Autor)
)
