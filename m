From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Fri, 01 Nov 2024 12:36:37 +0000
Message-ID: <352558.rc1825772165@nixpkgs.nixlore.dev>
In-Reply-To: <352558.r2409945224@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.r2409945224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1825772165
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    install -Dm644 jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    install -Dm644 pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://gitlab.com/dbohdan/jimlib/";
> +    description = "Personal standard library for Jim Tcl.";

A detail I forgot on the previous round:

```suggestion
    description = "Personal standard library for Jim Tcl";
```

This is all documented in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes by the way
