From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx.full: 1.0.9 -> 1.0.10
Date: Mon, 10 Mar 2025 05:20:20 +0000
Message-ID: <388603.c2709459455@nixpkgs.nixlore.dev>
In-Reply-To: <388603@nixpkgs.nixlore.dev>
References: <388603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388603#issuecomment-2709459455
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯  sudo ./result-bin/bin/scx_lavd           
05:19:48 [INFO] Autopilot mode is enabled by default.
Error: No such file or directory (os error 2)
```

Tried every other scheduler. Works for me. Only `scx_lavd` fails?
