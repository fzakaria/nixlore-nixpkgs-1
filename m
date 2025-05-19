From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer: crashes when clicking on "Chat"
Date: Mon, 19 May 2025 08:54:51 +0000
Message-ID: <407563.c2890194524@nixpkgs.nixlore.dev>
In-Reply-To: <407563@nixpkgs.nixlore.dev>
References: <407563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407563#issuecomment-2890194524
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I launch it from the console, wait for it to connect and then click on Chat, I only get this in the console:

```
❯ teamviewer 

Init...
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
Trace/breakpoint trap (Speicherabzug geschrieben)
```
In `/var/log/teamviewer/TeamViewer15_Logfile.log` I found these new lines:

[Teamviewer protocol.log](https://github.com/user-attachments/files/20280535/Teamviewer.protocol.log)
