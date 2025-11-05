From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 16:34:35 +0000
Message-ID: <414558.rc2495284992@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2495216770@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2495216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2495284992
X-GitHub-Login: RossSmyth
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

That doesn't work either. To all-packages it goes.
