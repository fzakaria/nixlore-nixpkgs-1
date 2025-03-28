From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]lightgbm: 4.5.0 -> 4.6.0
Date: Fri, 28 Mar 2025 10:01:10 +0000
Message-ID: <385918.rc2018285968@nixpkgs.nixlore.dev>
In-Reply-To: <385918.rc2018056204@nixpkgs.nixlore.dev>
References: <385918@nixpkgs.nixlore.dev> <385918.rc2018056204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385918#discussion_r2018285968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
> @@ -45,17 +45,48 @@ stdenv.mkDerivation rec {
> [...]
> +    hash = "sha256-vq/TlM87i1GNq0Rpy0OTulT9LF+uvi4PhOUz7ZNeceA=";
>    };
>  
> +  patches = [
> +    # Fix boost 1.83+ compatibility
> +    # https://github.com/microsoft/LightGBM/issues/6786
> +    # Patch taken from https://github.com/conda-forge/lightgbm-feedstock/pull/69
> +    ./boost-sha1.patch

Done!
