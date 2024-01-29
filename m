From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:14:30 +0000
Message-ID: <283768.c1914572276@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1914572276
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is ready for review, but I'm not sure what to do about this error:
```
pkgs.netmaker-pro: This is a new top-level package of the form `callPackage ./pkgs/by-name/ne/netmaker/package.nix { }`. Please define it in pkgs/by-name/ne/netmaker-pro/package.nix instead. See `pkgs/by-name/README.md` for more details. Since the second `callPackage` argument is not `{ }`, the manual `callPackage` (e.g. in `pkgs/top-level/all-packages.nix`) is still needed.
pkgs.nmctl: This is a new top-level package of the form `callPackage ./pkgs/by-name/ne/netmaker/package.nix { }`. Please define it in pkgs/by-name/nm/nmctl/package.nix instead. See `pkgs/by-name/README.md` for more details. Since the second `callPackage` argument is not `{ }`, the manual `callPackage` (e.g. in `pkgs/top-level/all-packages.nix`) is still needed.
```
seems to contradict itself
