<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="model.JavaBeans"%>
<%@ page import="java.util.ArrayList"%>

<%
ArrayList<JavaBeans> lista = (ArrayList<JavaBeans>) request.getAttribute("contatos");
%>

<!DOCTYPE html>
<html lang="pt-br">

<head>
<meta charset="UTF-8">

<title>Agenda de contatos</title>

<link rel="stylesheet" href="style.css">
<link rel="icon" href="imagens/notebook-of-contacts.png" />

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #4facfe, #00f2fe);
	min-height: 100vh;
	padding: 40px;
	display: flex;
	justify-content: center;
	align-items: flex-start;
}

.dashboard {
	width: 100%;
	max-width: 1200px;
	background: white;
	border-radius: 30px;
	padding: 35px;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.2);
}

.topo {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 30px;
	flex-wrap: wrap;
	gap: 20px;
}

.titulo {
	display: flex;
	align-items: center;
	gap: 15px;
}

.titulo img {
	width: 70px;
}

.titulo h1 {
	color: #333;
	font-size: 2rem;
}

.btn {
	display: inline-block;
	padding: 14px 26px;
	border-radius: 50px;
	text-decoration: none;
	font-weight: bold;
	background: linear-gradient(135deg, #4facfe, #00c6ff);
	color: white;
	transition: 0.3s;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
}

.btn:hover {
	transform: translateY(-2px) scale(1.03);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
}

.btn-delete {
	display: inline-block;
	padding: 12px 28px;
	background: linear-gradient(135deg, #ff5252, #ff1744);
	color: white;
	font-weight: 500;
	text-decoration: none;
	border: none;
	border-radius: 30px;
	cursor: pointer;
	font-size: 16px;
	font-family: Arial, sans-serif;
	font-weight: 500;
	transition: all 0.3s ease;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
}

.btn-delete:hover {
	transform: translateY(-2px) scale(1.05);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
}

.btn-delete:active {
	transform: scale(0.95);
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.2);
}

.table-container {
	overflow-x: auto;
	border-radius: 20px;
}

table {
	width: 100%;
	border-collapse: collapse;
	overflow: hidden;
	border-radius: 20px;
}

thead {
	background: linear-gradient(135deg, #4facfe, #00c6ff);
	color: white;
}

thead th {
	padding: 18px;
	text-align: left;
	font-size: 16px;
	letter-spacing: 0.5px;
}

tbody tr {
	transition: 0.2s;
}

tbody tr:nth-child(even) {
	background: #f7fbff;
}

tbody tr:hover {
	background: #dff4ff;
	transform: scale(1.003);
}

tbody td {
	padding: 18px;
	border-bottom: 1px solid #e5e5e5;
	color: #333;
	font-size: 15px;
}

.id-badge {
	background: #4facfe;
	color: white;
	padding: 6px 12px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: bold;
	display: inline-block;
}

.email {
	color: #0077cc;
	font-weight: 500;
}

@media ( max-width :768px) {
	.dashboard {
		padding: 20px;
	}
	.topo {
		flex-direction: column;
		align-items: flex-start;
	}
	.titulo h1 {
		font-size: 1.5rem;
	}
	table {
		min-width: 700px;
	}
}
</style>

</head>

<body>

	<div class="dashboard">

		<div class="topo">

			<div class="titulo">
				<img src="imagens/notebook-of-contacts.png">
				<h1>Agenda de contatos</h1>
			</div>

			<a href="novo.html" class="btn"> + Novo contato </a>

		</div>

		<div class="table-container">

			<table id="tabela">

				<thead>
					<tr>
						<th>ID</th>
						<th>Nome</th>
						<th>Telefone</th>
						<th>E-mail</th>
						<th>Opções</th>
					</tr>
				</thead>

				<tbody>

					<%
					for (int i = 0; i < lista.size(); i++) {
					%>

					<tr>

						<td><span class="id-badge"> #<%=lista.get(i).getId()%>
						</span></td>

						<td><%=lista.get(i).getNome()%></td>

						<td><%=lista.get(i).getFone()%></td>

						<td class="email"><%=lista.get(i).getEmail()%></td>

						<td><a href="select?id=<%=lista.get(i).getId()%>"
							class="btn">Editar</a> <a
							href="javascript: confirmar(<%=lista.get(i).getId()%>)"
							class="btn-delete">Excluir</a></td>

					</tr>

					<%
					}
					%>

				</tbody>

			</table>

		</div>

	</div>
	<script src="scripts/confirmador.js"></script>
</body>
</html>