From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 22 Feb 2024 14:38:03 +0000
Message-ID: <278454.rc1499350931@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1499173065@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1499173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1499350931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,160 @@
> +{ lib
> +, callPackage
> +, fetchFromGitHub
> +, fetchpatch
> +, makeWrapper
> +, python3

Then use `python3Packages.python.sitePackages` and `python3Packages.python.interpreter`.
