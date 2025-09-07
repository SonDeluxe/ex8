<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:import url="/includes/header.html" />
    <h1>Thanks for joining our email list</h1>

    <p>Here is the information that you entered:</p>

    <label style="width: 6em;"><strong>Email:</strong></label>
    <span>${user.email}</span><br>
    <label style="width: 6em;"><strong>First Name:</strong></label>
    <span>${user.firstName}</span><br>
    <label style="width: 6em;"><strong>Last Name:</strong></label>
    <span>${user.lastName}</span><br>
    
    <p><strong>First two users:</strong></p>
    <ul>
        <c:forEach var="u" items="${users}" begin="0" end="1">
            <li>${u.firstName} ${u.lastName} - ${u.email}</li>
        </c:forEach>
    </ul>
    
    <label style="width: 12em;"><strong>Customer Service Email:</strong></label>
    <span>${initParam.custServEmail}</span><br>
    
<p>To enter another email address, click on the Back 
    button in your browser or the Return button shown 
    below.</p>

    <form action="" method="post">
        <input type="hidden" name="action" value="join">
        <input type="submit" value="Return">
    </form>

<c:import url="/includes/footer.jsp" />