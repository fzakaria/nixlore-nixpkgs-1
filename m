From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages_5: disallow further version upgrades, fixup links
Date: Mon, 18 Dec 2023 16:54:58 +0000
Message-ID: <274980.rc1430422714@nixpkgs.nixlore.dev>
In-Reply-To: <274980.rc1429807590@nixpkgs.nixlore.dev>
References: <274980@nixpkgs.nixlore.dev> <274980.rc1429807590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274980#discussion_r1430422714
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/clr/default.nix b/pkgs/development/rocm-modules/5/clr/default.nix
> @@ -82,7 +82,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      "-DROCM_PATH=${rocminfo}"
>  
>      # Temporarily set variables to work around upstream CMakeLists issue
> -    # Can be removed once https://github.com/ROCm-Developer-Tools/hipamd/issues/55 is fixed
> +    # Can be removed once https://github.com/ROCm/hipamd/issues/55 is fixed

Changed to https://github.com/ROCm/rocm-cmake/issues/121.
