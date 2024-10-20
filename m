From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Sun, 20 Oct 2024 10:25:27 +0000
Message-ID: <330049.rc1807764648@nixpkgs.nixlore.dev>
In-Reply-To: <330049.patch.dcc8b99d856d@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.patch.dcc8b99d856d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1807764648
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/corefreq.nix b/nixos/modules/programs/corefreq.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.corefreq;
> +  kernelPackages = config.boot.kernelPackages;

Any reason for this variable? It seems like this is only used in the package option.
