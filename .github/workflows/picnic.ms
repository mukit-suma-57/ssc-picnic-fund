<!DOCTYPE html>
<html lang="bn">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SSC 2021 Picnic Fund</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f2f2f2;
    text-align:center;
}
h1{
    background:#4CAF50;
    color:white;
    padding:15px;
}
.container{
    background:white;
    width:95%;
    max-width:500px;
    margin:auto;
    padding:20px;
    border-radius:10px;
    box-shadow:0px 0px 10px gray;
}
input{
    padding:8px;
    margin:5px;
    width:40%;
}
button{
    padding:8px 12px;
    background:#4CAF50;
    color:white;
    border:none;
    border-radius:5px;
}
button:hover{
    background:#45a049;
}
table{
    width:100%;
    margin-top:15px;
    border-collapse:collapse;
}
th,td{
    padding:8px;
    border:1px solid #ddd;
}
th{
    background:#4CAF50;
    color:white;
}
.delete-btn{
    background:red;
}
.total{
    margin-top:15px;
    font-size:18px;
    font-weight:bold;
}
.lock{
    margin-top:10px;
    background:#2196F3;
}
</style>
</head>

<body>

<h1>SSC 2021 পিকনিক ফান্ড</h1>

<div class="container">

<div id="adminSection">
<input type="text" id="name" placeholder="বন্ধুর নাম">
<input type="number" id="amount" placeholder="টাকার পরিমাণ">
<br>
<button onclick="addData()">যোগ করুন</button>
<button class="lock" onclick="toggleLock()">View Mode চালু/বন্ধ</button>
</div>

<table>
<thead>
<tr>
<th>নাম</th>
<th>টাকা</th>
<th id="actionCol">অ্যাকশন</th>
</tr>
</thead>
<tbody id="tableBody"></tbody>
</table>

<div class="total">
মোট টাকা: <span id="totalAmount">0</span> টাকা
</div>

</div>

<script>

let data = JSON.parse(localStorage.getItem("picnicData")) || [];
let locked = false;

function saveData(){
    localStorage.setItem("picnicData", JSON.stringify(data));
}

function render(){
    let table = document.getElementById("tableBody");
    table.innerHTML = "";
    let total = 0;

    data.forEach((item,index)=>{
        let row = table.insertRow();
        row.insertCell(0).innerText = item.name;
        row.insertCell(1).innerText = item.amount + " টাকা";

        if(!locked){
            let cell = row.insertCell(2);
            let btn = document.createElement("button");
            btn.innerText = "মুছুন";
            btn.className="delete-btn";
            btn.onclick = function(){
                data.splice(index,1);
                saveData();
                render();
            }
            cell.appendChild(btn);
        }

        total += item.amount;
    });

    document.getElementById("totalAmount").innerText = total;

    document.getElementById("actionCol").style.display = locked ? "none" : "";
    document.getElementById("adminSection").style.display = locked ? "none" : "";
}

function addData(){
    let name = document.getElementById("name").value;
    let amount = parseInt(document.getElementById("amount").value);

    if(name==="" || isNaN(amount)){
        alert("সঠিক তথ্য দিন!");
        return;
    }

    data.push({name,amount});
    saveData();
    render();

    document.getElementById("name").value="";
    document.getElementById("amount").value="";
}

function toggleLock(){
    locked = !locked;
    render();
}

render();

</script>

</body>
</html>
