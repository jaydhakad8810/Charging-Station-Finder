package r3sys;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Time;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



/**
 * Servlet implementation class signin
 */
public class signin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public signin() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		Connection con=Dbconnection.connect();
		int id=0;
		String StationName=request.getParameter("StationName");
		String Address=request.getParameter("Address");
		String Area=request.getParameter("Area");
		String City=request.getParameter("City");
		String OpenTime=request.getParameter("OpenTime");
		String CloseTime=request.getParameter("CloseTime");
		String ContactNo=request.getParameter("ContactNo");
		String password=request.getParameter("Password");
		
		try{
			PreparedStatement pstmt=con.prepareStatement("insert into user values(?,?,?,?,?,?,?,?,?)");
			pstmt.setInt(1, id);
			pstmt.setString(2, StationName);
			pstmt.setString(3, Address);
			pstmt.setString(4, Area);
			pstmt.setString(5, City);
			pstmt.setString(6, OpenTime);
			pstmt.setString(7, CloseTime);
			pstmt.setString(8, ContactNo);
			pstmt.setString(9, password);

			System.out.println(StationName);
			System.out.println(password);
			
			int i=pstmt.executeUpdate();
			
			if(i<0)
			{
				
				response.sendRedirect("index.html");
			}
			else
			{
				response.sendRedirect("main.html");
			}
			
		}catch(SQLException e){
			e.printStackTrace();
		}

		
		
	}


	}


