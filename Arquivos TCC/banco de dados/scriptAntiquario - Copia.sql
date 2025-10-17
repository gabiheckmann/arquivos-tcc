-- drop database dbAntiquario;
create database dbAntiquario;
use dbAntiquario;

create table Cliente(
 IdCli int auto_increment primary key,
 NomeCli varchar(200) not null,
 DataNasc date not null,
 Email varchar(200) not null,
 Cpf char(11) not null,
 IdEndereco int not null
);
 alter table Cliente add constraint fk_idEndereco foreign key (IdEndereco) References Endereco(IdEndereco);

create table Endereco(
 IdEndereco int  auto_increment primary key,
 Rua varchar(200) not null,
 Num int not null,
 Complemento varchar(50) null, 
 Cep char(8) not null
);

create table Fornecedor(
 IdForn int  auto_increment primary key,
 NomeForn varchar(200) not null,
 Email varchar(200) not null,
 Cpf char(11) not null,
 Cnpj char(14) not null,
 Telefone char(11) not null,
 IdEndereco int not null
);
 alter table Fornecedor add constraint fk_idEndereco1 foreign key (IdEndereco) References Endereco(IdEndereco);
create table Produto(
IdProd int  auto_increment primary key,
Categoria varchar(50) not null,
historia varchar(400) not null,
Material varchar(100) not null,
Dimensao varchar(100) not null,
PrecoCompra Decimal(8,2) not null,
PrecoVenda Decimal (8,2) not null,
EstadoConservacao varchar(100) not null,
IdForn int not null,
IdImg int not null
);
alter table Produto add constraint fk_idFornecedor foreign key (IdForn) References Fornecedor(IdForn);
alter table Produto add constraint fk_idImg foreign key (IdImg) References Imagem(IdImg);

create table Pagamento(
 IdPag int  auto_increment primary key,
 tipo varchar(20) not null,
 codPix varchar(300),
 MsgRetorno varchar(100) not null,
 Num int not null
);
alter table Pagamento add constraint fk_idCartao foreign key (Num) References Cartao(Num);

create table Cartao(
 Num int  auto_increment primary key,
 Nome varchar(200) not null,
 Validade date not null,
 Cvv char(3) not null
);

create table Avaliacao(
 idAvaliacao int  auto_increment primary key,
 mensagem varchar(200), 
 notas Decimal(4,2),
 IdCli int not null
);
alter table Avaliacao add constraint fk_idCli foreign key (IdCli) References Cliente(IdCli);
 
create table NotaFiscal (
 IdNotaFiscal int auto_increment primary key,
 DataCompra date not null,
 Produtos varchar(300) not null,
 IdVenda int not null
);
alter table NotaFiscal add constraint fk_idVenda foreign key (IdVenda) References Venda(IdVenda);

create table Venda (
 IdVenda int  auto_increment primary key,
 DataVenda datetime not null,
 Valor decimal(8,2) not null,
 IdPag int not null,
 IdProd int not null,
 IdCli int not null
);
alter table Venda add constraint fk_idPag foreign key (IdPag) References Pagamento(IdPag);
alter table Venda add constraint fk_idProd foreign key (IdProd) References Produto(IdProd);
alter table Venda add constraint fk_idCli1 foreign key (IdCli) References Cliente(IdCli);

create table Login(
IdLogin int  auto_increment primary key,
Usuario varchar(100) not null,
Senha varchar(30) not null,
IdCli int not null
);
alter table Login add constraint fk_idCli2 foreign key (IdCli) References Cliente(IdCli);

create table Historico(
IdHistorico int  auto_increment primary key,
DataEntrada datetime not null,
IdProd int not null
);
alter table Historico add constraint fk_idProd1 foreign key (IdProd) References Produto(IdProd);

create table Imagem(
IdImg int  auto_increment primary key,
Url varchar(200) not null
);

