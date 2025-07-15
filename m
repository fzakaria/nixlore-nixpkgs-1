From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Tue, 15 Jul 2025 02:10:56 +0000
Message-ID: <421460.rc2206133046@nixpkgs.nixlore.dev>
In-Reply-To: <421460.rc2200643955@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.rc2200643955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2206133046
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -60,7 +59,7 @@ rustPlatform.buildRustPackage rec {
>    # https://github.com/wezterm/wezterm/blob/main/nix/flake.nix#L134
>    auditable = false;
>  
> -  cargoHash = "sha256-uYx5OykWHN4B73rXWMYg3Sl7B+o7uFJMyAFiLMlLCsA=";
> +  cargoHash = "sha256-bLiXQMX/Rg60IQB0g96kwwfDH9i1fc2ziAQcKRoTLp8=";

I think I must have just been unlucky in the packages I came across to use as references for making this work.  My first time doing anything in Nix really, still orientating myself.  Appreciate the pointers from your reviews.
