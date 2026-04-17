use WarungBerkah
GO


--Tabel Distributor
CREATE TABLE Distributor (
    ID_Distributor INT PRIMARY KEY IDENTITY(1,1),
    Nama_Supplier  VARCHAR(150) NOT NULL,
    Tahun_Mulai    INT,
    No_Kontrak     VARCHAR(50),
    Alamat_Gudang  VARCHAR(MAX), -- Composite
    Nomor_Kontak   VARCHAR(20)   -- Composite
);

-- Tabel Cabang 
CREATE TABLE Distributor_Cabang (
    ID_Cabang      INT PRIMARY KEY IDENTITY(1,1),
    ID_Distributor INT FOREIGN KEY REFERENCES Distributor(ID_Distributor),
    Nama_Kota      VARCHAR(100)
);

-- Tabel Faktur 
CREATE TABLE Faktur (
    No_Faktur       INT PRIMARY KEY IDENTITY(1,1),
    ID_Distributor  INT FOREIGN KEY REFERENCES Distributor(ID_Distributor),
    Tanggal_Pesan   DATE NOT NULL,
    Tanggal_Terima  DATE NOT NULL,
    Lama_Proses_Hari AS (DATEDIFF(DAY, Tanggal_Pesan, Tanggal_Terima))
);

-- Tabel Barang
CREATE TABLE Barang (
    ID_Barang   INT PRIMARY KEY IDENTITY(1,1),
    Nama_Barang VARCHAR(200) NOT NULL,
    Harga_Beli  MONEY NOT NULL,
    Harga_Jual  MONEY NOT NULL,
    Margin      AS (Harga_Jual - Harga_Beli)
);

-- Tabel Relasi
CREATE TABLE Detail_Faktur (
    ID_Detail INT PRIMARY KEY IDENTITY(1,1),
    No_Faktur INT FOREIGN KEY REFERENCES Faktur(No_Faktur),
    ID_Barang INT FOREIGN KEY REFERENCES Barang(ID_Barang),
    Qty       INT DEFAULT 1
);
GO

INSERT INTO Distributor (Nama_Supplier, Tahun_Mulai, No_Kontrak, Alamat_Gudang, Nomor_Kontak)
VALUES ('PT. Sumber Makmur', 2018, '123', 'Gudang Pusat A1', '0811223344');

INSERT INTO Distributor_Cabang (ID_Distributor, Nama_Kota)
VALUES (1, 'Sukabumi'), (1, 'Solo'), (1, 'Cirebon');

INSERT INTO Barang (Nama_Barang, Harga_Beli, Harga_Jual)
VALUES ('Beras Premium', 10000, 12000), 
       ('Minyak Goreng', 14000, 16500);

INSERT INTO Faktur (ID_Distributor, Tanggal_Pesan, Tanggal_Terima)
VALUES (1, '2026-01-10', '2026-01-15');


SELECT * FROM Barang;
SELECT * FROM Faktur;