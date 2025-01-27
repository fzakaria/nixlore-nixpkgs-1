From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-easyfocus: 0.2.0 -> 0.2.0-unstable-2025-01-15
Date: Mon, 27 Jan 2025 11:19:25 +0000
Message-ID: <374002.rc1930365817@nixpkgs.nixlore.dev>
In-Reply-To: <374002.patch.8a46507b9d42@nixpkgs.nixlore.dev>
References: <374002@nixpkgs.nixlore.dev> <374002.patch.8a46507b9d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374002#discussion_r1930365817
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-easyfocus/package.nix b/pkgs/by-name/sw/sway-easyfocus/package.nix
> @@ -15,16 +15,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "sway-easyfocus";
> -  version = "unstable-2023-11-05";
> +  version = "unstable-2025-01-14";

This version should technically be `0.2.0-unstable-2025-01-15` as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
