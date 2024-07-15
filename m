From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Mon, 15 Jul 2024 18:39:35 +0000
Message-ID: <323958.rc1678245683@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1678245683
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  appimageTools,
> +  undmg,
> +}:
> +let
> +  pname = "paperlib-bin";

I'm very sorry for not elaborating it enough.

By renaming the package to paperlib-bin, I mean moving `pkgs/by-name/pa/paperlib` to `pkg/by-name/pa/paperlib-bin`. You can still keep `pname = "paperlib"` unchanged.

Reference: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
> The pname attribute *should* be identical to the upstream package name.
