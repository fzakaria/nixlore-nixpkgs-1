From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 20:55:56 +0000
Message-ID: <415640.c2964181836@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2964181836
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a package option is more sane. Overlays have established performance costs, and nixpkgs has moved towards package options generally.

Also, I am not sure why you can't just set `config.nix.package = pkgs.lix`? This is supposed to also overwrite `nix` used by `nixos-rebuild-ng`.

https://github.com/NixOS/nixpkgs/blob/7fec418613bdbd70c6e3b9f9b6b3dab8cedefa6a/nixos/modules/installer/tools/tools.nix#L72-L76
