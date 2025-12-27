<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>AI Dual Chat</title>
    <style>
        body { margin: 0; font-family: system-ui; height: 100vh; display: flex; flex-direction: column; background: #111; color: white; }
        .header { display: flex; justify-content: space-around; padding: 10px; background: #222; }
        .container { display: flex; flex: 1; overflow: hidden; gap: 2px; }
        .chat-box { flex: 1; display: flex; flex-direction: column; background: #1e1e1e; font-size: 14px; overflow-y: auto; padding: 10px; border: 1px solid #333; }
        .input-area { padding: 15px; background: #222; display: flex; gap: 10px; }
        textarea { flex: 1; height: 50px; border-radius: 10px; padding: 10px; border: none; }
        button { background: #007aff; color: white; border: none; border-radius: 10px; padding: 0 20px; font-weight: bold; }
        select { background: #333; color: white; border-radius: 5px; padding: 5px; }
        .label { font-size: 10px; text-transform: uppercase; color: #888; margin-bottom: 5px; }
    </style>
</head>
<body>
    <div class="header">
        <select id="modelL">
            <option value="openai/gpt-4o-mini">ChatGPT</option>
            <option value="anthropic/claude-3-haiku">Claude</option>
            <option value="google/gemini-flash-1.5">Gemini</option>
            <option value="perplexity/sonar-reasoning">Perplexity</option>
        </select>
        <select id="modelR">
            <option value="anthropic/claude-3-haiku">Claude</option>
            <option value="openai/gpt-4o-mini">ChatGPT</option>
            <option value="google/gemini-flash-1.5">Gemini</option>
            <option value="perplexity/sonar-reasoning">Perplexity</option>
        </select>
    </div>

    <div class="container">
        <div id="outL" class="chat-box"><div class="label">IA Sinistra</div></div>
        <div id="outR" class="chat-box"><div class="label">IA Destra</div></div>
    </div>

    <div class="input-area">
        <textarea id="prompt" placeholder="Scrivi a entrambe..."></textarea>
        <button onclick="askAI()">Invia</button>
    </div>

    <script>
        const API_KEY =  "sk-0I-v1-660...19d""INSERISCI_QUI_LA_TUA_CHIAVE_OPENROUTER";

        async function callOpenRouter(model, prompt, elementId) {
            const out = document.getElementById(elementId);
            out.innerHTML += `<p style="color:#007aff"><b>Tu:</b> ${prompt}</p>`;
            
            const response = await fetch("https://openrouter.ai/api/v1/chat/completions", {
                method: "POST",
                headers: {
                    "Authorization": `Bearer ${API_KEY}`,
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({
                    "model": model,
                    "messages": [{"role": "user", "content": prompt}]
                })
            });
            const data = await response.json();
            const reply = data.choices[0].message.content;
            out.innerHTML += `<p><b>AI:</b> ${reply}</p>`;
            out.scrollTop = out.scrollHeight;
        }

        function askAI() {
            const p = document.getElementById('prompt').value;
            if(!p) return;
            callOpenRouter(document.getElementById('modelL').value, p, 'outL');
            callOpenRouter(document.getElementById('modelR').value, p, 'outR');
            document.getElementById('prompt').value = "";
        }
    </script>
</body>
</html>
