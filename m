From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Wed, 17 Apr 2024 19:23:13 +0000
Message-ID: <277549.c2062040313@nixpkgs.nixlore.dev>
In-Reply-To: <277549@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#issuecomment-2062040313
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie  I am using Hyprland. Interestingly enough I switched over  to `plasma6`  with wayland to try as well and I received the `No touchbar device found` Error.

Heres what I did
```bash
nix-build -A tiny-dfr
cd result/bin
sudo ./tiny-dfr
```
