<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura2020.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Product List</title>

    <style>
        /* Fondo con degradado */
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #0b8793 0%, #360033 100%);
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        /* Contenedor principal */
        .session-container {
            background-color: #ffffff;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
            width: 100%;
            max-width: 400px;
            border-top: 5px solid #0b8793;
        }

        /* Etiqueta */
        .title-label {
            display: block;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 1.2rem;
            letter-spacing: 1px;
            text-align: center;
            border-bottom: 1px solid #eee;
            padding-bottom: 10px;
        }

        /* ListBox */
        select {
            width: 100%;
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 6px;
            font-size: 1rem;
            color: #444;
            background-color: #fafafa;
            transition: all 0.3s ease;
            outline: none;
        }

        select:focus {
            border-color: #0b8793;
            box-shadow: 0 0 8px rgba(11, 135, 147, 0.2);
            background-color: #fff;
        }

        option {
            padding: 8px;
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <!-- DataSource -->
        <asp:SqlDataSource 
            runat="server" 
            ID="sdsListBoxProduct"
            ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
            SelectCommand="SELECT ProductID, Product 
                           FROM Product 
                           ORDER BY Product;">
        </asp:SqlDataSource>

        <!-- Contenedor -->
        <div class="session-container">

            <asp:Label 
                runat="server" 
                Text="Product List"
                CssClass="title-label" />

            <asp:ListBox 
                runat="server" 
                ID="libProduct"
                DataSourceID="sdsListBoxProduct"
                DataTextField="Product"
                DataValueField="ProductID"
                Rows="7">
            </asp:ListBox>

        </div>

    </form>

</body>
</html>