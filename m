From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Sun, 15 Dec 2024 20:05:49 +0000
Message-ID: <355232.rc1885835740@nixpkgs.nixlore.dev>
In-Reply-To: <355232.rc1885833467@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.rc1885833467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1885835740
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binexport/package.nix b/pkgs/by-name/bi/binexport/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    + lib.optionalString enableBinaryNinja ''
> +      mkdir -p $out/lib
> +      mv $out/binexport-prefix/binexport*_binaryninja.so $out/lib
> +    ''
> +    + lib.optionalString enableIDA ''
> +      mkdir -p $out/lib
> +      mv $out/binexport-prefix/binexport*_ida*.so $out/lib
> +    ''

I think I just got lazy and completely forgot about the different file extensions
