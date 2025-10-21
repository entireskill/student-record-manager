<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Form</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
	<div class="container mt-4">
        <div class="card">
            <div class="card-body">
        <%-- JSTL 'if' tag checks if we are editing an existing student --%>
        <c:if test="${student != null}">
            <%-- In Edit Mode, the form action points to 'update' --%>
            <form action="update" method="post">
            <h1>Edit Student</h1>
            <%-- This hidden field is crucial to know which student to update --%>
            <input type="hidden" name="id" value="<c:out value='${student.id}' />" />
        </c:if>
        <c:if test="${student == null}">
            <%-- In Add Mode, the form action points to 'add' --%>
            <form action="add" method="post">
            <h1>Add New Student</h1>
        </c:if>

 			<div class="mb-3">
            <label for="name">Name:</label><br>
            <%-- The 'value' attribute is pre-filled with the student's data --%>
            <input type="text" id="name" name="name" value="<c:out value='${student.name}' />" required size="50"><br><br>
            </div>
            
            <div class="mb-3">
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" value="<c:out value='${student.email}' />" required size="50"><br><br>
			</div>
			
			<div class="mb-3">
            <label for="course">Course:</label><br>
            <input type="text" id="course" name="course" value="<c:out value='${student.course}' />" size="50"><br><br>
            </div>
            
            <button type="submit" class="btn btn-primary btn-sm">Save Student</button>
        </form>
        </div>
        </div>
        <br>
        <a href="listStudents" class="btn btn-link mt-2">Back to Student List</a>
    </div>
</body>
</html>