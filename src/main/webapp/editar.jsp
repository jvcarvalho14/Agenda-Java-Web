<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <title>Cadastro de Contatos</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

  <div class="container">
    <h1>Editar contato</h1>

    <!-- ✔️ nome do formulário + validação -->
    <form name="frmContato" action="update" method="post" onsubmit="return validar()">

      <table>
       <tr>
          <td><label>ID:</label></td>
          <td><input type="text" name="id" readonly value="<%out.print(request.getAttribute("id")); %>"></td>
        </tr>
        
        <tr>
          <td><label>Nome:</label></td>
          <td><input type="text" name="nome" value="<%out.print(request.getAttribute("nome")); %>"></td>
        </tr>

        <tr>
          <td><label>Telefone:</label></td>
          <td><input type="text" name="telefone" value="<%out.print(request.getAttribute("fone")); %>"></td>
        </tr>

        <tr>
          <td><label>Email:</label></td>
          <td><input type="email" name="email" value="<%out.print(request.getAttribute("email")); %>"></td>
        </tr>
      </table>

      <div class="btn-container">
        <input type="submit" value="Salvar" class="btn">
      </div>

    </form>

  </div>

 
  <script src="scripts/validador.js"></script>

</body>
</html>