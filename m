From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.7.2 -> 1.7.3
Date: Mon, 26 May 2025 15:14:22 +0000
Message-ID: <410978.c2910072249@nixpkgs.nixlore.dev>
In-Reply-To: <410978@nixpkgs.nixlore.dev>
References: <410978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410978#issuecomment-2910072249
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess many rebuilds come from libadwaita -> zenity -> sdl3 -> sdl2-compat -> ffmpeg (https://github.com/NixOS/nixpkgs/pull/393386 has 3052 linux rebuilds).

https://github.com/NixOS/nixpkgs/blob/63708ac2f55eb87845b117038485370d6cb7aa58/pkgs/by-name/sd/sdl3/package.nix#L85-L88
