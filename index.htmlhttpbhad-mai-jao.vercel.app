<!DOCTYPE html>
<html lang="hi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mera Bharat Mahan</title>
<style>
*{box-sizing:border-box}
body{margin:0;font-family:Arial;background:#eef2f7;color:#182235}
header{background:#102b50;color:white;text-align:center;padding:22px 10px}
header h1{margin:0;font-size:25px}
header p{margin:7px 0 0}
main{max-width:650px;margin:20px auto;padding:12px}
.card{background:white;border-radius:15px;padding:18px;margin-bottom:17px;box-shadow:0 3px 15px #0001}
.meter{background:#dce8d8;border:9px solid #555;border-radius:18px;padding:22px 12px;text-align:center;transform:scale(var(--zoom,1));transform-origin:top center;margin:12px 0 25px}
.meter small{display:block;color:#333;font-weight:bold}
.screen{background:#c5d4b7;border:3px solid #63745b;border-radius:8px;padding:15px;margin:12px auto;max-width:310px;font-family:monospace;font-size:30px;color:#172b19;overflow-wrap:anywhere}
.demo{color:#b42318;font-size:13px;font-weight:bold}
label{display:block;margin:12px 0 5px;font-weight:bold}
input{width:100%;padding:12px;border:1px solid #bbc4d1;border-radius:8px;font-size:16px}
button{padding:12px 15px;border:0;border-radius:8px;background:#1456a0;color:white;font-size:15px;margin:5px 3px;cursor:pointer}
button.secondary{background:#475569}
.actions{display:flex;flex-wrap:wrap;gap:5px}
footer{text-align:center;padding:20px;color:#64748b}
</style>
</head>
<body>
<header>
<h1>🇮🇳 Mera Bharat Mahan</h1>
<p>Digital Meter Demo & Editor</p>
</header>
<main>
<div class="card">
<h2>Meter Preview</h2>
<div class="demo">DEMO ONLY — NOT AN ACTUAL UTILITY METER</div>
<div class="meter" id="meter">
<small id="meterTitle">DIGITAL METER</small>
<div class="screen" id="display">000125.50</div>
<small id="meterNumber">METER NO: 123456</small>
</div>
<div class="actions">
<button onclick="zoom(0.1)">Zoom +</button>
<button class="secondary" onclick="zoom(-0.1)">Zoom −</button>
<button class="secondary" onclick="resetZoom()">Reset Zoom</button>
</div>
</div>
<div class="card">
<h2>Meter Edit Options</h2>
<label>Meter Text</label>
<input id="titleInput" value="DIGITAL METER">
<label>Meter Number</label>
<input id="numberInput" value="123456">
<label>Demo Display Reading</label>
<input id="readingInput" value="000125.50">
<label>Demo Tax Amount (₹)</label>
<input id="taxInput" type="number" value="0" min="0">
<button onclick="updateMeter()">Update Meter</button>
</div>
<div class="card">
<h2>Demo Details</h2>
<p>Meter Number: <b id="showNumber">123456</b></p>
<p>Demo Reading: <b id="showReading">000125.50</b></p>
<p>Demo Tax: ₹<b id="showTax">0</b></p>
<button onclick="window.print()">Print Demo</button>
</div>
</main>
<footer>Mera Bharat Mahan | Educational Demo</footer>
<script>
let zoomLevel=1;
function zoom(n){
zoomLevel=Math.min(1.6,Math.max(0.7,zoomLevel+n));
document.documentElement.style.setProperty('--zoom',zoomLevel);
}
function resetZoom(){
zoomLevel=1;
document.documentElement.style.setProperty('--zoom',1);
}
function updateMeter(){
let title=document.getElementById('titleInput').value;
let number=document.getElementById('numberInput').value;
let reading=document.getElementById('readingInput').value;
let tax=Math.max(0,Number(document.getElementById('taxInput').value)||0);
document.getElementById('meterTitle').textContent=title;
document.getElementById('meterNumber').textContent='METER NO: '+number;
document.getElementById('display').textContent=reading;
document.getElementById('showNumber').textContent=number;
document.getElementById('showReading').textContent=reading;
document.getElementById('showTax').textContent=tax.toFixed(2);
}
</script>
</body>
</html>
