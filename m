From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: cudaPackages.cudaFlags -> cudaPackages.flags
Date: Wed, 14 May 2025 02:39:51 +0000
Message-ID: <406545.rc2087926586@nixpkgs.nixlore.dev>
In-Reply-To: <406545.patch.4938f79c957d@nixpkgs.nixlore.dev>
References: <406545@nixpkgs.nixlore.dev> <406545.patch.4938f79c957d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406545#discussion_r2087926586
X-GitHub-Login: winterqt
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

This should probably be kept with a warning until 25.05 branchoff, no?
