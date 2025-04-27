From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport 402324 to release 24.11] starship: 1.21.1 -> 1.22.1
Date: Sun, 27 Apr 2025 19:29:59 +0000
Message-ID: <402347.rc2062705146@nixpkgs.nixlore.dev>
In-Reply-To: <402347.rc2062704664@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev> <402347.rc2062704664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347#discussion_r2062705146
X-GitHub-Login: 4evy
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

Yeah, my bad. I was just dealing with a `yazi` PR, so it was still on my mind 😄
