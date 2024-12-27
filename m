From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf4: 4.2.15 -> 4.3.0
Date: Fri, 27 Dec 2024 21:07:51 +0000
Message-ID: <359497.rc1898714145@nixpkgs.nixlore.dev>
In-Reply-To: <359497.rc1863774050@nixpkgs.nixlore.dev>
References: <359497@nixpkgs.nixlore.dev> <359497.rc1863774050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359497#discussion_r1898714145
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf4/package.nix b/pkgs/by-name/hd/hdf4/package.nix
> @@ -20,46 +19,19 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://support.hdfgroup.org/ftp/HDF/releases/HDF${finalAttrs.version}/src/hdf-${finalAttrs.version}.tar.bz2";
> -    hash = "sha256-veA171oc1f29Cn8fpcF+mLvVmTABiaxNI08W6bt7yxI=";
> +  src = fetchFromGitHub {
> +    owner = "HDFGroup";
> +    repo = "hdf4";
> +    rev = "refs/tags/hdf4.3.0";

Done.
