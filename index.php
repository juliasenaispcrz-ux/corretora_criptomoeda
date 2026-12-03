<?php
$host = "localhost";
$usuario = "root";         
$senha = "";                
$banco = "corretora_cripto";

$conexao = new mysqli($host, $usuario, $senha, $banco);

if ($conexao->connect_error) {
    http_response_code(500);
    header("Content-Type: application/json; charset=UTF-8");
    echo json_encode(["erro" => "Falha na conexão: " . $conexao->connect_error]);
    exit;
}
$conexao->set_charset("utf8mb4");
