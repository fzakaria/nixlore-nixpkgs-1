From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 03:21:36 +0000
Message-ID: <325630.rc1676699213@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675560081@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676699213
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shark/package.nix b/pkgs/by-name/sh/shark/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  openssl,
> +  stdenv,
> +}:
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "shark";
> +    version = "4.1.0";

Thanks @SuperSandro2000 !

> May 21, 2024: We made some updates to Shark, and if you you clone the repository, it should work nicely. You might call this Shark 4.1.0, however, we will not do official Shark releases anymore. We will try to maintain the current status of the library. Please simply checkout the most recent versions from the GitHub repository.

Shark will not have any more official releases. [c.f](https://shark-ml.github.io/Shark/) will be just maintained, as they mentioned in readme so I named it as 4.1.0. 

This package also is specific to OTB, do you recommend this to be moved inside OTB as well ?
