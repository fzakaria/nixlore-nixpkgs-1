From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 5: should not set `services.xserver.displayManager.defaultSession`
Date: Mon, 26 Feb 2024 06:29:47 +0000
Message-ID: <291501.c1963407436@nixpkgs.nixlore.dev>
In-Reply-To: <291501@nixpkgs.nixlore.dev>
References: <291501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291501#issuecomment-1963407436
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, it seems `services.xserver.displayManager.defaultSession` should not be set in desktop manager config file since I've looked up `gnome.nix` and `xfce.nix`, and find out that they don't set this option.
