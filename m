From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 31 Oct 2024 09:16:06 +0000
Message-ID: <352558.rc1824125706@nixpkgs.nixlore.dev>
In-Reply-To: <352558.r2407424590@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.r2407424590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1824125706
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/lib/jimlib
> +    cp $src/jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    cp $src/pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://wiki.tcl-lang.org/page/jimlib";
> +    description = "Jimlib is a personal standard library for Jim Tcl.";

```suggestion
    description = "Personal standard library for Jim Tcl.";
```
