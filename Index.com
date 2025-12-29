<!DOCTYPE html>
<html>
<head>
  <title>System Alert</title>
  <style>
    body {
      background-color: black;
      color: #00ff00;
      font-family: monospace;
      padding: 20px;
    }
  </style>
</head>
<body>

<h3>⚠️ SYSTEM WARNING ⚠️</h3>
<p id="msg"></p>

<script>
let text = [
  "Initializing system...",
  "Connecting to server...",
  "IP detected...",
  "Accessing files...",
  "Uploading data...",
  "",
  "😂 JUST A PRANK 😂"
];

let i = 0;
function show() {
  if (i < text.length) {
    document.getElementById("msg").innerHTML += text[i] + "<br>";
    i++;
    setTimeout(show, 1000);
  }
}
show();
</script>

</body>
</html>
