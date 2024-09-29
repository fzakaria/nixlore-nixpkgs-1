From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sun, 29 Sep 2024 00:04:08 +0000
Message-ID: <343326.rc1779820760@nixpkgs.nixlore.dev>
In-Reply-To: <343326.rc1779809526@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.rc1779809526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779820760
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

All new packages that can go in `pkgs/by-name`, must go there. Even if you tried, an automated check would tell you to use `by-name`. Some time in the future all other packages(when applicable) will be moved to `by-name`: https://github.com/NixOS/nixpkgs/pull/211832
