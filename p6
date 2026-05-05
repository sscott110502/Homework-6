<!DOCTYPE html>
<html>
<head>
    <title>Delivery Address</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

    <style>
        body {
            background-color: #ffe6f0; /* light pink */
        }
        .address-box {
            background-color: white;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 8px;
        }
    </style>

    <script>
        function setupAddresses() {
            document.getElementById("addr1").innerHTML =
                "Stevie Scott<br>504 College Dr.<br>Apt 2A<br>Albany, GA 31705<br>United States<br>Phone: 229-500-2283";

            document.getElementById("addr2").innerHTML =
                "Amazon Hub Locker<br>1811 N St Augustine Rd<br>Valdosta, GA 31601<br>United States";
        }

        function deliverAddress1() {
            alert("Delivering to Stevie Scott's Home Address");
        }

        function deliverAddress2() {
            alert("Delivering to Amazon Hub Locker");
        }

        function editAddress(id) {
            alert("Editing " + id);
        }

        function removeAddress(id) {
            document.getElementById(id).innerHTML = "Address Removed";
        }

        function useNewAddress() {
            let name = document.forms["addressForm"]["fullname"].value;
            let phone = document.forms["addressForm"]["phone"].value;
            let address = document.forms["addressForm"]["address"].value;
            let apt = document.forms["addressForm"]["apt"].value;
            let city = document.forms["addressForm"]["city"].value;
            let zip = document.forms["addressForm"]["zip"].value;

            if (name === "" || phone === "" || address === "" || city === "" || zip === "") {
                alert("Please fill out all required fields.");
            } else {
                alert("New address saved for: " + name);
            }
        }

        function documentReady() {
            setupAddresses();
        }
    </script>
</head>

<body onload="documentReady()">

<div class="container">
    <h2>Select a shipping address</h2>

    <div class="row">
        <!-- Address 1 -->
        <div class="col-sm-4 address-box">
            <p id="addr1"></p>
            <button class="btn btn-warning" type="button" onclick="deliverAddress1()">
                Deliver to this address
            </button>
            <br><br>
            <button class="btn btn-default" type="button" onclick="editAddress('addr1')">Edit</button>
            <button class="btn btn-danger" type="button" onclick="removeAddress('addr1')">Remove</button>
        </div>

        <!-- Address 2 -->
        <div class="col-sm-4 address-box">
            <p id="addr2"></p>
            <button class="btn btn-warning" type="button" onclick="deliverAddress2()">
                Deliver to this address
            </button>
            <br><br>
            <button class="btn btn-default" type="button" onclick="editAddress('addr2')">Edit</button>
            <button class="btn btn-danger" type="button" onclick="removeAddress('addr2')">Remove</button>
        </div>
    </div>

    <hr>

    <h3>Add a new address</h3>

    <form name="addressForm">
        <div class="form-group">
            <label>Country/Region</label>
            <select name="country" class="form-control">
                <option>United States</option>
                <option>Canada</option>
            </select>
        </div>

        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="fullname" class="form-control" placeholder="Stevie Scott">
        </div>

        <div class="form-group">
            <label>Phone Number</label>
            <input type="tel" name="phone" class="form-control">
        </div>

        <div class="form-group">
            <label>Street Address</label>
            <input type="text" name="address" class="form-control">
        </div>

        <div class="form-group">
            <label>Apt / Suite / Unit</label>
            <input type="text" name="apt" class="form-control">
        </div>

        <div class="form-group">
            <label>City</label>
            <input type="text" name="city" class="form-control">
        </div>

        <div class="form-group">
            <label>State</label>
            <select name="state" class="form-control">
                <option>Select</option>
                <option>GA</option>
                <option>FL</option>
                <option>CA</option>
            </select>
        </div>

        <div class="form-group">
            <label>ZIP Code</label>
            <input type="text" name="zip" class="form-control">
        </div>

        <button type="button" class="btn btn-success" onclick="useNewAddress()">
            Use this address
        </button>
    </form>
</div>

</body>
</html>
