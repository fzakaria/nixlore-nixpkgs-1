From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.9.29 -> 0.9.31
Date: Wed, 10 Apr 2024 00:25:53 +0000
Message-ID: <299789.rc1558521790@nixpkgs.nixlore.dev>
In-Reply-To: <299789.patch.dbd5d47b0338@nixpkgs.nixlore.dev>
References: <299789@nixpkgs.nixlore.dev> <299789.patch.dbd5d47b0338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299789#discussion_r1558521790
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-c/default.nix b/pkgs/development/tools/rust/cargo-c/default.nix
> @@ -13,16 +13,16 @@
> [...]
> +  version = "0.9.31";
>  
>    src = fetchCrate {
>      inherit pname;
>      # this version may need to be updated along with package version
> -    version = "${version}+cargo-0.76.0";
> -    hash = "sha256-Uy5Bm8WwN3jQO2btnV/ayxTlIJAe5q2FUvhxCCrn9U8=";
> +    version = "${version}+cargo-0.78.0";

just curious, does this mean that this release requires Cargo 0.78.0?
