-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20260814.7ff5dd5b7e
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2026 at 11:53 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `corretora_cripto`
--

-- --------------------------------------------------------

--
-- Table structure for table `conta`
--
CREATE TABLE `conta` (
  `id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `moeda_fiduciaria` char(3) NOT NULL,
  `saldo` decimal(18,2) NOT NULL DEFAULT '0.00',
  `data_abertura` date NOT NULL DEFAULT (curdate())
) ;

-- --------------------------------------------------------

--
-- Table structure for table `criptomoeda`
--
CREATE TABLE `criptomoeda` (
  `id` int NOT NULL,
  `nome` varchar(60) NOT NULL,
  `simbolo` varchar(10) NOT NULL,
  `descricao_projeto` text,
  `data_criacao` date NOT NULL,
  `data_lancamento_venda` date NOT NULL,
  `site_oficial` varchar(200) DEFAULT NULL,
  `valor_maximo_historico` decimal(18,8) DEFAULT NULL,
  `valor_minimo_historico` decimal(18,8) DEFAULT NULL,
  `ativa` tinyint(1) NOT NULL DEFAULT '1'
) ;

-- --------------------------------------------------------

--
-- Table structure for table `endereco`
--
CREATE TABLE `endereco` (
  `id` int NOT NULL,
  `usuario_id` int NOT NULL,
  `cep` char(8) NOT NULL,
  `estado` char(2) NOT NULL,
  `cidade` varchar(80) NOT NULL,
  `rua` varchar(120) NOT NULL,
  `bairro` varchar(80) NOT NULL,
  `numero` varchar(10) NOT NULL,
  `complemento` varchar(60) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `historico_preco`
--
CREATE TABLE `historico_preco` (
  `id` int NOT NULL,
  `criptomoeda_id` int NOT NULL,
  `data_hora_medicao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valor_atual` decimal(18,8) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `usuario`
--
CREATE TABLE `usuario` (
  `id` int NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `cpf` char(11) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `email_confirmado` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(15) NOT NULL DEFAULT 'PENDENTE',
  `data_cadastro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `conta`
--
ALTER TABLE `conta`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_conta_usuario_moeda` (`usuario_id`,`moeda_fiduciaria`),
  ADD KEY `idx_conta_usuario` (`usuario_id`);

--
-- Indexes for table `criptomoeda`
--
ALTER TABLE `criptomoeda`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cripto_simbolo` (`simbolo`),
  ADD KEY `idx_cripto_ativa` (`ativa`);

--
-- Indexes for table `endereco`
--
ALTER TABLE `endereco`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_endereco_usuario` (`usuario_id`),
  ADD KEY `idx_endereco_cidade` (`cidade`,`estado`);

--
-- Indexes for table `historico_preco`
--
ALTER TABLE `historico_preco`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_hist_cripto_data` (`criptomoeda_id`,`data_hora_medicao` DESC);

--
-- Indexes for table `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuario_email` (`email`),
  ADD UNIQUE KEY `uq_usuario_cpf` (`cpf`),
  ADD KEY `idx_usuario_email` (`email`),
  ADD KEY `idx_usuario_cpf` (`cpf`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `conta`
--
ALTER TABLE `conta`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `criptomoeda`
--
ALTER TABLE `criptomoeda`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `endereco`
--
ALTER TABLE `endereco`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `historico_preco`
--
ALTER TABLE `historico_preco`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `conta`
--
ALTER TABLE `conta`
  ADD CONSTRAINT `fk_conta_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `endereco`
--
ALTER TABLE `endereco`
  ADD CONSTRAINT `fk_endereco_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `historico_preco`
--
ALTER TABLE `historico_preco`
  ADD CONSTRAINT `fk_hist_cripto` FOREIGN KEY (`criptomoeda_id`) REFERENCES `criptomoeda` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
