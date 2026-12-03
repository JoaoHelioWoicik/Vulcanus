CREATE SCHEMA `vulcanus` ;

CREATE TABLE classe_personagem (
	id_classe INTEGER PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    poder_da_alma VARCHAR(30),
);
CREATE TABLE personagem (
	id_personagem INTEGER PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    vida INTEGER NOT NULL,
    id_inventario INTEGER NOT NULL,
    FOREIGN KEY (id_inventario) REFERENCES inventario(id_inventario),
    love INTEGER NOT NULL,
    posicao_x FLOAT NOT NULL,
    posicao_y FLOAT NOT NULL,
    id_classe INTEGER,
    usos_restantes_de_poder INTEGER NOT NULL,
    FOREIGN KEY (id_classe) REFERENCES classe_personagem(id_classe)
);
CREATE TABLE item (
    id_item INTEGER PRIMARY KEY,
    nome VARCHAR(40) NOT NULL,
    ataque INTEGER NOT NULL,
    defesa INTEGER NOT NULL
);
CREATE TABLE inventario (
    id_inventario INTEGER PRIMARY KEY,
    id_item1 INTEGER,
    FOREIGN KEY (id_item1) REFERENCES item(id_item),
    id_item2 INTEGER,
    FOREIGN KEY (id_item2) REFERENCES item(id_item),
    id_item3 INTEGER,
    FOREIGN KEY (id_item3) REFERENCES item(id_item),
    id_item4 INTEGER,
    FOREIGN KEY (id_item4) REFERENCES item(id_item),
);