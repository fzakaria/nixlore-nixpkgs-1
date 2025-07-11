From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Fri, 11 Jul 2025 12:46:54 +0000
Message-ID: <421460.rc2200643955@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2200643955
X-GitHub-Login: SuperSandro2000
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

```suggestion
  cargoHash = "sha256-chMbDMT8UWaiGovlzYn1UD8VFqb9UYHMDDx/A62wQsY=";
```
