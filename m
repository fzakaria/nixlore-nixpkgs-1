From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.zesty: init at 0.1
Date: Sun, 22 Jun 2025 07:36:20 +0000
Message-ID: <418849.rc2160251163@nixpkgs.nixlore.dev>
In-Reply-To: <418849.patch.ca8c81b07cdc@nixpkgs.nixlore.dev>
References: <418849@nixpkgs.nixlore.dev> <418849.patch.ca8c81b07cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418849#discussion_r2160251163
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  mkTclDerivation,
> +  fetchFromGitHub,
> +  tcllib,
> +}:
> +
> +mkTclDerivation rec {

Please use `finalAttrs`.

https://github.com/NixOS/nixpkgs/issues/310373
