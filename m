From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma via xrdp: keyboard layout issue
Date: Thu, 13 Jun 2024 04:43:46 +0000
Message-ID: <319356.c2164361897@nixpkgs.nixlore.dev>
In-Reply-To: <319356@nixpkgs.nixlore.dev>
References: <319356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319356#issuecomment-2164361897
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xev` from `nix-shell -p xorg.xev` reports Arrow Down as keycode 104, `KP_Enter`

`setxkbmap -query`:
```
WARNING: Running setxkbmap against an Xwayland server
rules: evdev
model: pc105
layout: us
```
