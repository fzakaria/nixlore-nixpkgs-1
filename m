From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: cudaPackages.cudaFlags -> cudaPackages.flags
Date: Wed, 14 May 2025 07:25:54 +0000
Message-ID: <406545.rc2088252366@nixpkgs.nixlore.dev>
In-Reply-To: <406545.rc2087926586@nixpkgs.nixlore.dev>
References: <406545@nixpkgs.nixlore.dev> <406545.rc2087926586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406545#discussion_r2088252366
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -82,9 +82,6 @@ let
>        __attrsFailEvaluation = true;
>      };
>  
> -    # TODO(@connorbaker): `cudaFlags` is an alias for `flags` which should be removed in the future.
> -    cudaFlags = flags;

The alias was moved to `pkgs/development/cuda-modules/aliases.nix`

EDIT: Maybe this correctly links to the file: https://github.com/NixOS/nixpkgs/pull/406545/files#diff-d6928320a2c1b49a1351902a0e9683ed7f05d63fe6cdef002e4c8d365d322c13
