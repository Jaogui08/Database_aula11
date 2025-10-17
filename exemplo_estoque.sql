create database estoque;
use estoque;

create table vendas(
	id_venda int primary key auto_increment,
    produto varchar(50) not null,
    quantidade int not null,
    preco decimal(10,2) not null
);

insert into vendas(produto, quantidade, preco) values ('Produto A', 10, 19.99),
('Produto B', 5, 29.99),
('Produto A', 8, 19.99),
('Produto C', 15, 39.99),
('Produto B', 12, 29.99),
('Produto C', 7, 39.99);

select * from vendas;

select count(*) as total_vendas
from vendas;

select sum(quantidade) as total_produtos_vendidos
from vendas;

select avg(preco) as media_preco
from vendas;

select min(preco) as menor_preco
from vendas;

select max(preco) as maior_preco
from vendas;

select produto, count(*) as total_vendas
from vendas
group by produto;

select produto, sum(quantidade) as total_produtos_vendidos
from vendas
group by produto;

select produto, avg(preco) as media_precos
from vendas
group by produto;

select produto, min(preco) as menor_preco
from vendas
group by produto;

select produto, max(preco) as maior_preco
from vendas
group by produto;

select produto, sum(quantidade) as total_quantidade
from vendas
group by produto
having total_quantidade >= 18;

select * from vendas
order by preco desc;

select * from vendas
limit 3;

select produto, preco, 
	(select max(preco) from vendas) as maior_preco
from vendas;

select produto, preco
from vendas
where preco >= (select avg(preco) from vendas);