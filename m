From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deutex: init at 5.2.3
Date: Wed, 21 May 2025 17:57:59 +0000
Message-ID: <409483.rc2100875219@nixpkgs.nixlore.dev>
In-Reply-To: <409483.patch.35cfb482381f@nixpkgs.nixlore.dev>
References: <409483@nixpkgs.nixlore.dev> <409483.patch.35cfb482381f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409483#discussion_r2100875219
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "Command-line tool to reate and modify WAD files for games built on the original Doom engine";
> +    homepage = "https://github.com/Doom-Utils/deutex";
> +    #license = lib.licenses;

This needs to be sorted out. I can see `GPL2Plus` and `LGPL2`, the third license state the following:
```
The parts of DeuTex that have been written by Olivier Montanuy,
Kevin McGrail, André Majorel and other contributors are
distributed under the terms of version 2 of the GNU general
public license (GPL).

This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2 of the License, or
(at your option) any later version.
```
