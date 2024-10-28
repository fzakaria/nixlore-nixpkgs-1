From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Mon, 28 Oct 2024 16:41:01 +0000
Message-ID: <351774.c2442096950@nixpkgs.nixlore.dev>
In-Reply-To: <351774@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#issuecomment-2442096950
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
result/bin/arrpc 
[arRPC] arRPC v3.4.0
[arRPC > bridge] listening on 1337
[arRPC > ipc] listening at /run/user/1000/discord-ipc-0
[arRPC > websocket] 6463 in use!
[arRPC > websocket] listening on 6464
[arRPC > process] started
zsh: killed     result/bin/arrpc
```
after 10 minutes of runtime, killed with `kill -9 <pid>`
