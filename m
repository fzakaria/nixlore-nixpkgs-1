From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 22:21:39 +0000
Message-ID: <374694.rc1992376149@nixpkgs.nixlore.dev>
In-Reply-To: <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1992376149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -38,23 +65,55 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
> [...]
> +    # Needs thunks to be enabled
> +    # "thunkgen_tests"
> +
> +    # Needs prebuilt binaries
> +    # "gcc_target_tests_64"
> +    # "gcc_target_tests_32"
> +    # "posix_tests"
> +    # "gvisor_tests"

Why not remove those and add a comment that not everything was added here?
