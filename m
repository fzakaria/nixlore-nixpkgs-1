From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Fri, 01 Nov 2024 00:41:29 +0000
Message-ID: <352558.rc1825312244@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1824125111@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1824125111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1825312244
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

Makes sense, thank you for checking. Updated
