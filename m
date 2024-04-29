From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Mon, 29 Apr 2024 23:45:25 +0000
Message-ID: <307833.rc1583935377@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1583935377
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix
> @@ -40,6 +77,7 @@ stdenv.mkDerivation rec {
>      (lib.cmakeBool "OIDN_DEVICE_CUDA" cudaSupport)
>      (lib.cmakeFeature "TBB_INCLUDE_DIR" "${tbb.dev}/include")
>      (lib.cmakeFeature "TBB_ROOT" "${tbb}")
> +    (lib.cmakeBool "OIDN_DEVICE_METAL" appleMetalSupport)

Please preserve alphabetization.
