<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura18.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>

    <form id="form1" runat="server">

        <div>

            <asp:SqlDataSource 
                runat="server" 
                ID="sdsDropDownListCategory"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT CategoryID, Category 
                               FROM Category 
                               ORDER BY Category">
            </asp:SqlDataSource>

            <asp:SqlDataSource 
                runat="server" 
                ID="sdsListBoxProduct"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT ProductID, Product 
                               FROM Product 
                               WHERE CategoryID = @CategoryID
                               ORDER BY Product">

                <SelectParameters>

                    <asp:ControlParameter 
                        ControlID="ddlCategory"
                        Name="CategoryID"
                        PropertyName="SelectedValue"
                        Type="Int32" />

                </SelectParameters>

            </asp:SqlDataSource>

            <asp:Label 
                runat="server" 
                Text="Category">
            </asp:Label>

            <br />

            <asp:DropDownList 
                runat="server"
                ID="ddlCategory"
                AutoPostBack="true"
                DataSourceID="sdsDropDownListCategory"
                DataTextField="Category"
                DataValueField="CategoryID">
            </asp:DropDownList>

            <br /><br />

            <asp:Label 
                runat="server" 
                Text="Product">
            </asp:Label>

            <br />

            <asp:ListBox 
                runat="server"
                ID="libProduct"
                DataSourceID="sdsListBoxProduct"
                DataTextField="Product"
                DataValueField="ProductID"
                Rows="7">
            </asp:ListBox>

            <br /><br />

            <asp:Label 
                runat="server" 
                Text="4845321">
            </asp:Label>

        </div>

    </form>

</body>
</html>
