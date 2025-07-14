From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Mon, 14 Jul 2025 04:00:31 +0000
Message-ID: <421460.rc2203804878@nixpkgs.nixlore.dev>
In-Reply-To: <421460.rc2200643955@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.rc2200643955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2203804878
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

@SuperSandro2000 I just ran the update script again to bump to `07-10` from `07-01`, but I am still getting this same cargo hash here.  Presumably the logic for computing the cargo lock hash is wrong, but it seemed aligned with what I understood from other packages doing this.
