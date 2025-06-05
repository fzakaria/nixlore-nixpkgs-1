From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Thu, 05 Jun 2025 20:42:20 +0000
Message-ID: <303690.rc2130291085@nixpkgs.nixlore.dev>
In-Reply-To: <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r2130291085
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-minus/package.nix b/pkgs/by-name/do/doom64ex-minus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      DOOM 64 Remastered release. To extract it from the GOG
> +      installer, run:
> +      ``` bash
> +      nix-shell -p innoextract.out --run \
> +      'innoextract -g /path/to/installer.exe \
> +      -I DOOM64.WAD -d ~/.local/share/doom64ex-minus'
> +      ```
> +    '';

Is it possible to add a fixed output derivation , that pins said input to a specific hash value? I would feel much more comfortable running this, if I knew we would agree on the data file hash.
