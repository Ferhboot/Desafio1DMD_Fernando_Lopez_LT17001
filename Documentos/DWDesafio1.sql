create database DWDesafio1; 
GO

use DWDesafio1;
GO

CREATE TABLE [DimAlbum]
(
    [AlbumId] INT NOT NULL,
    [Title] NVARCHAR(160) NOT NULL,
    CONSTRAINT [PK_Album] PRIMARY KEY CLUSTERED ([AlbumId])
);
GO
CREATE TABLE [DimArtist]
(
    [ArtistId] INT NOT NULL,
    [Name] NVARCHAR(120),
    CONSTRAINT [PK_Artist] PRIMARY KEY CLUSTERED ([ArtistId])
);
GO
CREATE TABLE [DimCustomer]
(
    [CustomerId] INT NOT NULL,
    [FullName] NVARCHAR(61) NOT NULL,
    [Company] NVARCHAR(80),
    [Address] NVARCHAR(300),
    [Phone] NVARCHAR(24),
    [Email] NVARCHAR(60) NOT NULL,
    CONSTRAINT [PK_Customer] PRIMARY KEY CLUSTERED ([CustomerId])
);
GO
CREATE TABLE [DimGenre]
(
    [GenreId] INT NOT NULL,
    [Name] NVARCHAR(120),
    CONSTRAINT [PK_Genre] PRIMARY KEY CLUSTERED ([GenreId])
);
GO
CREATE TABLE [DimMediaType]
(
    [MediaTypeId] INT NOT NULL,
    [Name] NVARCHAR(120),
	CONSTRAINT [PK_MediaType] PRIMARY KEY CLUSTERED ([MediaTypeId])
);
GO
CREATE TABLE [DimTrack]
(
    [TrackId] INT NOT NULL,
    [Name] NVARCHAR(200) NOT NULL,
    [Milliseconds] INT NOT NULL,
    [Bytes] INT,
    [UnitPrice] NUMERIC(10,2) NOT NULL,
	CONSTRAINT [PK_Track] PRIMARY KEY CLUSTERED ([TrackId])
);
GO

CREATE TABLE FactSales (
    [FactSalesId] INT IDENTITY(1,1) PRIMARY KEY,
    [CustomerId] INT NOT NULL,
    [TrackId] INT NOT NULL,
    [AlbumId] INT NOT NULL,
    [ArtistId] INT NOT NULL,
    [GenreId] INT NOT NULL,
    [MediaTypeId] INT NOT NULL,
    [InvoiceDate] DATETIME NOT NULL,
	[BillingCountry] NVARCHAR(40),
    [Quantity] INT NOT NULL,
    [UnitPrice] DECIMAL(10,2) NOT NULL,
    [MontoVenta] DECIMAL(12,2) NOT NULL,

    CONSTRAINT [FK_FactSales_DimCustomer] FOREIGN KEY ([CustomerId]) REFERENCES [DimCustomer]([CustomerId]),
    CONSTRAINT [FK_FactSales_DimTrack] FOREIGN KEY ([TrackId]) REFERENCES [DimTrack]([TrackId]),
    CONSTRAINT [FK_FactSales_DimAlbum] FOREIGN KEY ([AlbumId]) REFERENCES [DimAlbum]([AlbumId]),
    CONSTRAINT [FK_FactSales_DimArtist] FOREIGN KEY ([ArtistId]) REFERENCES [DimArtist]([ArtistId]),
    CONSTRAINT [FK_FactSales_DimGenre] FOREIGN KEY ([GenreId]) REFERENCES [DimGenre]([GenreId]),
    CONSTRAINT [FK_FactSales_DimMediaType] FOREIGN KEY ([MediaTypeId]) REFERENCES [DimMediaType]([MediaTypeId])
);