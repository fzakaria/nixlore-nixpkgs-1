From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: fix path patch
Date: Sun, 14 Apr 2024 08:30:52 +0000
Message-ID: <303748.rc1564559704@nixpkgs.nixlore.dev>
In-Reply-To: <303748.rc1564284757@nixpkgs.nixlore.dev>
References: <303748@nixpkgs.nixlore.dev> <303748.rc1564284757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303748#discussion_r1564559704
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/test-ps2pdf-plugin.nix b/pkgs/applications/graphics/inkscape/test-ps2pdf-plugin.nix
> @@ -0,0 +1,58 @@
> [...]
> +  inkscape test.ps -o -
> +
> +  echo eps test
> +
> +  inkscape ${svg_file} --export-type=eps -o test.eps
> +  inkscape test.eps -o -
> +
> +  touch $out

Thanks you very much, oversaw that inkscape does not return an error code, ...
