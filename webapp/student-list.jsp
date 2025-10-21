<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Records</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
	<div class="container mt-4">
	<div class="d-flex justify-content-between align-items-center mb-3">
        <h1>Student Record Manager</h1>
        
        <%-- This link will eventually go to our "add student" form --%>
        <a href="student-form.jsp">Add New Student</a>
        </div>
        <hr>
        
        <table class="table table-striped table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Course</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%-- This loop iterates over the studentList sent from the servlet --%>
                <c:forEach var="student" items="${studentList}">
                    <tr>
                        <td><c:out value="${student.id}" /></td>
                        <td><c:out value="${student.name}" /></td>
                        <td><c:out value="${student.email}" /></td>
                        <td><c:out value="${student.course}" /></td>
                        <td>
                            <%-- These links will eventually handle editing and deleting --%>
                            <a href="edit?id=${student.id}" class="btn btn-warning btn-sm">Edit</a>
                            &nbsp;&nbsp;&nbsp;
                            <a href="delete?id=${student.id}" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this record?')">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>