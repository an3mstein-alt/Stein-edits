<!DOCTYPE html>
<html>
<head>
    <title>STEIN</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background-color: #0f0f0f; 
            color: #00ff00; 
        }
        .chat-container { 
            width: 400px; 
            height: 600px; 
            border: 1px solid #00ff00; 
            padding: 10px; 
            background-color: #1a1a1a; 
        }
        .chat-log { 
            overflow-y: auto; 
            height: 500px; 
            background-color: #1a1a1a; 
        }
        .message { 
            margin-bottom: 10px; 
        }
        .user { 
            text-align: right; 
        }
        .marquee {
            width: 100%;
            overflow: hidden;
            white-space: nowrap;
            box-sizing: border-box;
            animation: marquee 10s linear infinite;
        }
        @keyframes marquee {
            0%   { text-indent: 100%; }
            100% { text-indent: -100%; }
        }
    </style>
</head>
<body>
    <div class="marquee">STEIN BOOTS CHAT CLOUD</div>
    <div class="chat-container">
        <div class="chat-log" id="chat-log"></div>
        <input id="user-input" type="text" placeholder="Type a message...">
        <button onclick="sendMessage()">Send</button>
    </div>

    <script>
        function sendMessage() {
            const userInput = document.getElementById('user-input').value;
            const chatLog = document.getElementById('chat-log');
            chatLog.innerHTML += `<div class="message user">${userInput}</div>`;
            // Add AI response logic here
            document.getElementById('user-input').value = '';
        }
    </script>
</body>
</html>
