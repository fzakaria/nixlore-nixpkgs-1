From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.citeproc-py: Remove nose dependency and re-enable tests
Date: Fri, 26 Jul 2024 20:26:22 +0000
Message-ID: <330237.rc1693576894@nixpkgs.nixlore.dev>
In-Reply-To: <330237.patch.fdc84b488f40@nixpkgs.nixlore.dev>
References: <330237@nixpkgs.nixlore.dev> <330237.patch.fdc84b488f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330237#discussion_r1693576894
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
> @@ -2,39 +2,41 @@
> [...]
> -  checkPhase = "nosetests tests";
> -  doCheck = false; # seems to want a Git repository, but fetchgit with leaveDotGit also fails
> +
>    pythonImportsCheck = [ "citeproc" ];
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/brechtm/citeproc-py";

This has moved to https://github.com/citeproc-py/citeproc-py.
