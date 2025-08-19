<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.*" %>
<%@ page import="r3sys.*" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>

<head>
    <style>
        body {
            background-image: url('https://images.squarespace-cdn.com/content/v1/5f3b08d4515c242514c95656/f7890c9c-7fcc-439b-b285-5d1328b375c1/commercial-ev-charging-station.jpg?format=1500w');
            background-repeat: no-repeat;
            background-size: cover;
            background-position: center;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        table {
            background-image: url('https://res.cloudinary.com/practicaldev/image/fetch/s--Zhu5E2Bm--/c_imagga_scale,f_auto,fl_progressive,h_900,q_auto,w_1600/https://dev-to-uploads.s3.amazonaws.com/i/02lxssgxrwv7ywp2lhix.jpg');
            background-repeat: no-repeat;
            background-size: cover;
            background-position: center;
            border-collapse: collapse;
            width: 80%;
            max-width: 800px;
        }

        th,
        td {
            padding: 10px;
            text-align: left;
            border: 1px solid black;
            color: white;
            font-weight: bold;
            font-size: 16px;
        }

        th {
            background-color: #333;
        }

        tr:nth-child(even) {
            background-color: #555;
        }

        tr:nth-child(odd) {
            background-color: #444;
        }
    </style>
</head>

<body>
   
 

    <table>
        <tr>
            <th>StationName</th>
            <th>Address</th>
            <th>Area</th>
            <th>City</th>
            <th>OpenTime</th>
            <th>CloseTime</th>
            <th>ContactNo</th>
        </tr>

        <% 
        try {
            String City = request.getParameter("City");
            String Area = request.getParameter("Area");

            Connection con = Dbconnection.connect();
            PreparedStatement pst = con.prepareStatement("select * from user where City=? and Area=?");
            pst.setString(1, City);
            pst.setString(2, Area);
            ResultSet resultSet = pst.executeQuery();

            while (resultSet.next()) {
        %>
        <tr>
            <td><%= resultSet.getString("StationName") %></td>
            <td><%= resultSet.getString("Address") %></td>
            <td><%= resultSet.getString("Area") %></td>
            <td><%= resultSet.getString("City") %></td>
            <td><%= resultSet.getString("OpenTime") %></td>
            <td><%= resultSet.getString("CloseTime") %></td>
            <td><%= resultSet.getString("ContactNo") %></td>
        </tr>
        <%
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        %>
    </table>
</body>

</html>
