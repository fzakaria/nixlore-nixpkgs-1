From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 31 Oct 2024 09:42:15 +0000
Message-ID: <352558.rc1824159449@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1824127110@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1824127110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1824159449
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib/jimlib
> +    cp $src/jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    cp $src/pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://wiki.tcl-lang.org/page/jimlib";

Gitlab makes sense to me, updated
