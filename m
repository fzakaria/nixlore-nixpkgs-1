From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Wed, 18 Dec 2024 00:37:13 +0000
Message-ID: <363124.rc1889423443@nixpkgs.nixlore.dev>
In-Reply-To: <363124.rc1888314919@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.rc1888314919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1889423443
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    for i in 16 24 32 48 64 96 128 256 512; do
> +      mkdir -p $out/share/icons/''${i}x$i/apps
> +      rsvg-convert -w $i -h $i -f png $src/icons/qsp-logo-vector.svg -o $out/share/icons/''${i}x$i/apps/qsp.png
> +    done
> +  '';
> +  meta = {
> +    description = "Qt Quest Soft Player";
> +    license = lib.licenses.mit;

That's perfectly fine, lots of packages already do that
