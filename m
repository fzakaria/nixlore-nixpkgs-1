From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 16:51:31 +0000
Message-ID: <414558.rc2495337912@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2495216770@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2495216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2495337912
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wild-wrapped/package.nix b/pkgs/by-name/wi/wild-wrapped/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +  lib,
> +  stdenv,
> +  wrapBintoolsWith,
> +  buildPackages,
> +  wild,
> +}:
> +let
> +  ldWrapper = ../../../build-support/bintools-wrapper/ld-wrapper.sh;

Yeah that's fair. Thanks for giving it a shot.
