From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:34:40 +0000
Message-ID: <298388.rc1545511466@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.f579c74f3c20@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.f579c74f3c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545511466
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
> @@ -42,6 +43,15 @@ stdenv.mkDerivation (finalAttrs: {
>      libxml2
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "extend-isa-compatibility-check.patch";
> +      url = "https://salsa.debian.org/rocm-team/rocr-runtime/-/raw/076026d43bbee7f816b81fea72f984213a9ff961/debian/patches/0004-extend-isa-compatibility-check.patch";

This change is also by Cordell Bloor, leading to the same questions as above.
