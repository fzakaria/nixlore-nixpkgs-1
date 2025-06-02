From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Mon, 02 Jun 2025 11:48:39 +0000
Message-ID: <410796.rc2120910345@nixpkgs.nixlore.dev>
In-Reply-To: <410796.patch.4d6b2347d030@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev> <410796.patch.4d6b2347d030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#discussion_r2120910345
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -12,18 +12,17 @@
> [...]
> +  unstableGitUpdater,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication {
>    pname = "ranger";
> -  version = "1.9.4";
> -

This empty line looks like it was probably removed by mistake.
