From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix patch hash
Date: Tue, 09 Jan 2024 13:25:03 +0000
Message-ID: <279798.rc1446086498@nixpkgs.nixlore.dev>
In-Reply-To: <279798.rc1446030293@nixpkgs.nixlore.dev>
References: <279798@nixpkgs.nixlore.dev> <279798.rc1446030293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279798#discussion_r1446086498
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>      (fetchurl {
>        name = "aarch64-darwin.patch";
>        url = "https://github.com/oneapi-src/oneTBB/pull/258/commits/86f6dcdc17a8f5ef2382faaef860cfa5243984fe.patch";
> -      sha256 = "sha256-JXqrFPCb3q1vfxk752tQu7HhApCB4YH2LoVnGRwmspk=";
> +      hash = "sha256-ZAWzx/NOenTDBWt58sm9qEG4zC++92Xs2eSjxhGwZ4U=";
>      })

Good point, I didn't even catch that it's not fetchpatch :(
