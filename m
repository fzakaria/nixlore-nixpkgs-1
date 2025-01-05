From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finalcut: init at 0.9.1
Date: Sun, 05 Jan 2025 15:42:38 +0000
Message-ID: <371143.rc1903295596@nixpkgs.nixlore.dev>
In-Reply-To: <371143.rc1903286312@nixpkgs.nixlore.dev>
References: <371143@nixpkgs.nixlore.dev> <371143.rc1903286312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371143#discussion_r1903295596
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalcut/package.nix b/pkgs/by-name/fi/finalcut/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = {
> +    description = "A text-based widget toolkit";
> +    homepage = "https://github.com/gansm/finalcut";
> +    license = lib.licenses.lgpl3Plus;

But here https://github.com/gansm/finalcut/blob/c294f2857fed6b0c63b1a3d157bbc66352e9fbd4/final/final.h#L9-L12:
```
* FINAL CUT is free software; you can redistribute it and/or modify    *
* it under the terms of the GNU Lesser General Public License as       *
* published by the Free Software Foundation; either version 3 of       *
* the License, or (at your option) any later version.                  *
```
