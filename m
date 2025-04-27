From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport 402324 to release 24.11] starship: 1.21.1 -> 1.22.1
Date: Sun, 27 Apr 2025 19:27:34 +0000
Message-ID: <402347.rc2062704664@nixpkgs.nixlore.dev>
In-Reply-To: <402347.patch.f9cfdf58a7ba@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev> <402347.patch.f9cfdf58a7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347#discussion_r2062704664
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -57,7 +57,8 @@ rustPlatform.buildRustPackage rec {
>          --zsh <($out/bin/starship completions zsh)
>      '';
> 
> -  cargoHash = "sha256-Z/dMKExGemssCMqRzQ58xXxXvbFR84WX3KI2pC20omI=";
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-B2CCrSH2aTcGEX96oBxl/27hNMdDpdd2vxdt0/nlN6I=";

The commit message has a prefix of `yazi:`. Shouldn't that be `starship:`?
