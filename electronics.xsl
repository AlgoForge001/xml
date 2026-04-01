<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Electronics Store</title>

    <style>
        body {
            text-align: center;   /* center heading */
            font-family: Arial;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            border-collapse: collapse;
            margin-left: auto;   /* center table */
            margin-right: auto;
            width: 60%;
        }

        th, td {
            border: 1px solid black;
            padding: 10px;
            text-align: center;  /* center text inside table */
        }

        th {
            background-color: orange;
        }
    </style>

</head>

<body>

<h2>Electronics Product Details</h2>

<table>
<tr>
<th>Product Name</th>
<th>Brand</th>
<th>Price (₹)</th>
</tr>

<xsl:for-each select="electronics/product">
<tr>
<td><xsl:value-of select="name"/></td>
<td><xsl:value-of select="brand"/></td>
<td><xsl:value-of select="price"/></td>
</tr>
</xsl:for-each>

</table>

</body>
</html>

</xsl:template>
</xsl:stylesheet>