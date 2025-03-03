From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 22:03:42 +0000
Message-ID: <367695.rc1978308793@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978308793
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocprofiler/default.nix b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
> @@ -48,32 +44,35 @@ let
> [...]
> +    # (replaceVars ./0001-fix-shell-scripts.patch {
> +    #   rocmtoolkit_merged = rocmtoolkit-merged;
> +    # })
>  
> -    # Fix for missing uint32_t not defined
> -    ./0002-include-stdint-in-version.patch
> +    # # Fix for missing uint32_t not defined
> +    # ./0002-include-stdint-in-version.patch

Can this be removed?
