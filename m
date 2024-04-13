From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: fix path patch
Date: Sat, 13 Apr 2024 22:14:57 +0000
Message-ID: <303748.rc1564284757@nixpkgs.nixlore.dev>
In-Reply-To: <303748.patch.fae8ec30eabc@nixpkgs.nixlore.dev>
References: <303748@nixpkgs.nixlore.dev> <303748.patch.fae8ec30eabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303748#discussion_r1564284757
X-GitHub-Login: jtojnar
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

This builds even without the patch.
