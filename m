From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrapaper: init at 3.3.2
Date: Thu, 04 Apr 2024 14:38:25 +0000
Message-ID: <300104.c2037397765@nixpkgs.nixlore.dev>
In-Reply-To: <300104@nixpkgs.nixlore.dev>
References: <300104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300104#issuecomment-2037397765
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It reads to me like `python3Packages.buildPythonApplication` is to be used with `setup.py` based apps. The build system is meson in this case. Does it really make sense to use `buildPythonApplication`?

That is not limited to `pyproject`. See these packages by me:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/va/varia/package.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/as/ascii-draw/package.nix#L55
