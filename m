From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Sat, 02 Mar 2024 07:01:16 +0000
Message-ID: <286522.c1974531675@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1974531675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do also note that if you use Plasma 6, it's probably a good idea to make sure all your _manually installed_ KDE applications come from `pkgs.kdePackages` and not from the old `pkgs.libsForQt5`.

There are a few lines like
```
angelfish = libsForQt5.kdeGear.angelfish
```
in `pkgs/top-level/aliases.nix`. Should we update them to use `kdePackages`?
