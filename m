From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Fri, 22 Nov 2024 11:37:45 +0000
Message-ID: <352558.rc1853778288@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1853650838@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1853650838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1853778288
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    homepage = "https://gitlab.com/dbohdan/jimlib/";
> +    description = "Personal standard library for Jim Tcl";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.tcltk
> +      lib.licenses.bsd3
> +    ];
> +    platforms = lib.platforms.all;

It depends on (jim)tcl, so it's going to be restricted to its platforms anyways, and jimlib itself doesn't look platform-dependent to me (except for a few commands), so I think `all` is fine
