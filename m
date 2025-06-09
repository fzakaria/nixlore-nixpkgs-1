From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 01:59:58 +0000
Message-ID: <415100.rc2134921213@nixpkgs.nixlore.dev>
In-Reply-To: <415100.patch.bd0770a8ede4@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev> <415100.patch.bd0770a8ede4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2134921213
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    --set LD_LIBRARY_PATH ${
> +      lib.makeLibraryPath [
> +        mesa
> +        libglvnd
> +        libsideswap-client
> +      ]
> +    } \
> +    --set LIBGL_DRIVERS_PATH ${mesa}/lib/dri

Removed LIBGL_DRIVERS_PATH setting, it works without it!
