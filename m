From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 23 Feb 2024 06:16:14 +0000
Message-ID: <278454.rc1500245947@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1499173065@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1499173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1500245947
X-GitHub-Login: litchipi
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

Thanks, fixed it
