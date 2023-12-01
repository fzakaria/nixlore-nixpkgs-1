From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trigger-control: unstable-2023-06-18 -> 1.5.1
Date: Fri, 01 Dec 2023 05:08:01 +0000
Message-ID: <271340.rc1411613448@nixpkgs.nixlore.dev>
In-Reply-To: <271340.rc1411611105@nixpkgs.nixlore.dev>
References: <271340@nixpkgs.nixlore.dev> <271340.rc1411611105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271340#discussion_r1411613448
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trigger-control/package.nix b/pkgs/by-name/tr/trigger-control/package.nix
> @@ -41,6 +44,15 @@ stdenv.mkDerivation rec {
>      libdecor
>    ];
>  
> +  patches = [
> +    # Fix build on clang https://github.com/Etaash-mathamsetty/trigger-control/pull/23
> +    (fetchpatch {
> +      name = "clang.patch";
> +      url = "https://github.com/Etaash-mathamsetty/trigger-control/pull/23/commits/bbec33296fdac7e2ca0398ae19ca8de8ad883407.patch";

Done
