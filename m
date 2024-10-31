From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 31 Oct 2024 17:58:41 +0000
Message-ID: <352558.rc1824929231@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1824125111@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1824125111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1824929231
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp $src/jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    cp $src/pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://wiki.tcl-lang.org/page/jimlib";
> +    description = "Jimlib is a personal standard library for Jim Tcl.";
> +    license = licenses.mit;

Updated the license block. The line mentioning BSD ](https://gitlab.com/dbohdan/jimlib/-/blob/master/jimlib.tcl#L77 ) refers to code reused from tcllib, which is listed as Tcl licensed on nixpkgs.

Doesn't seem like there's a full license text included for BSD in either jimlib or upstream tcllib so I omitted it as I can't determine which version it was originally referring to
