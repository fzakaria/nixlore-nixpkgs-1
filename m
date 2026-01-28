From: "jamesobutler" <jamesobutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Wed, 28 Jan 2026 13:43:19 +0000
Message-ID: <355116.rc2736704476@nixpkgs.nixlore.dev>
In-Reply-To: <355116.rc2361274855@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.rc2361274855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r2736704476
X-GitHub-Login: jamesobutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +let
> +  pname = "Slicer3D";
> +  version = "5.6.2";
> +
> +  hwloc_old = hwloc.overrideAttrs (
> +    old:
> +    let
> +      hwloc_version = "1.11.9";

The Slicer superbuild was updated to build oneTBB from source (as of https://github.com/Slicer/Slicer/commit/ccc23152d551301f0889ba49871f93cb775dae4d) and it was updated to version `2022.3.0` (as of https://github.com/Slicer/Slicer/commit/15500a48e5ad5ce8495e61a2eac043a85a429291) from the previous `2021.5`.
