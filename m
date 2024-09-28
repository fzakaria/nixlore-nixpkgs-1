From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 28 Sep 2024 22:23:05 +0000
Message-ID: <343326.rc1779809526@nixpkgs.nixlore.dev>
In-Reply-To: <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779809526
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  mkYarnPackage,
> +  fetchYarnDeps,
> +  fetchFromGitHub,
> +}:
> +
> +mkYarnPackage rec {
> +  pname = "vscode-ng-language-service";

The `pname` should probably be the same as the package in the path `pkgs/by-name/../<pname>/package.nix`.

Even if the repository is called `vscode-ng-language-service`, in my opinion `angular-language-server` is a much more representative name.
