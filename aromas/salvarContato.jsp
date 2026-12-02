
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
request.setCharacterEncoding("UTF-8");

String nome = request.getParameter("nome");
String telefone = request.getParameter("telefone");
String email = request.getParameter("email");
String mensagem = request.getParameter("mensagem");

if (nome != null && telefone != null &&
    email != null && mensagem != null &&
    !nome.trim().isEmpty() &&
    !telefone.trim().isEmpty() &&
    !email.trim().isEmpty() &&
    !mensagem.trim().isEmpty()) {

    try {
        Class.forName("com.mysql.jdbc.Driver");

        Connection conexao = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/aromas",
            "root",
            ""
        );

        String sql = "INSERT INTO cliente (nome, telefone, email, mensagem) VALUES (?, ?, ?, ?)";

        PreparedStatement stmt = conexao.prepareStatement(sql);

        stmt.setString(1, nome);
        stmt.setString(2, telefone);
        stmt.setString(3, email);
        stmt.setString(4, mensagem);

        stmt.executeUpdate();

        stmt.close();
        conexao.close();

        response.sendRedirect("contato.html?sucesso=1");

    } catch (Exception e) {
        e.printStackTrace();
        out.println("Erro ao salvar mensagem: " + e.getMessage());
    }

} else {
    out.println("Preencha todos os campos.");
}
%>
