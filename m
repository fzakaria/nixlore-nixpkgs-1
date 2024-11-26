From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.2 -> 0.10.0
Date: Tue, 26 Nov 2024 17:02:31 +0000
Message-ID: <357177.rc1858927864@nixpkgs.nixlore.dev>
In-Reply-To: <357177.rc1852013027@nixpkgs.nixlore.dev>
References: <357177@nixpkgs.nixlore.dev> <357177.rc1852013027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357177#discussion_r1858927864
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -209,7 +213,10 @@ buildPythonPackage rec {
>      changelog = "https://github.com/tinygrad/tinygrad/releases/tag/v${version}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ GaetanLepage ];
> -    # Requires unpackaged pyobjc-framework-libdispatch and pyobjc-framework-metal
> -    broken = stdenv.hostPlatform.isDarwin;
> +    badPlatforms = [

We can continue this discussion in https://github.com/NixOS/nixpkgs/pull/348192/files#r1858923693
