From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: tokio-runtime-worker overflowed its stack
Date: Mon, 18 Aug 2025 13:50:40 +0000
Message-ID: <402923.c3197028953@nixpkgs.nixlore.dev>
In-Reply-To: <402923@nixpkgs.nixlore.dev>
References: <402923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402923#issuecomment-3197028953
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the graphical ui requires the taskbar user service to be running. That one should be binding to /usr - Do you have that running when you see these errors?

```
systemctl status --user warp-taskbar
```
