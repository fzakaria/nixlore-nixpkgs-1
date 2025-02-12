From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Wed, 12 Feb 2025 09:51:58 +0000
Message-ID: <381255.rc1952320928@nixpkgs.nixlore.dev>
In-Reply-To: <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev> <381255.patch.a9c2521b79fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#discussion_r1952320928
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flipperzero-toolchain/package.nix b/pkgs/by-name/fl/flipperzero-toolchain/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "flipperzero-toolchain";
> +  version = "39";
> +
> +  src = fetchurl {
> +    url = "https://update.flipperzero.one/builds/toolchain/gcc-arm-none-eabi-12.3-x86_64-linux-flipper-${version}.tar.gz";
> +    sha256 = "sha256-wETFkjP2b278+FSv/i1eCdutBNaHCdUTvHYLHZiJWFM=";

```suggestion
    hash = "sha256-wETFkjP2b278+FSv/i1eCdutBNaHCdUTvHYLHZiJWFM=";
```
