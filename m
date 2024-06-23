From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-tool: unstable-2023-11-14 -> 0.1.0-unstable-2024-06-14
Date: Sun, 23 Jun 2024 13:24:12 +0000
Message-ID: <321943.rc1650075405@nixpkgs.nixlore.dev>
In-Reply-To: <321943.patch.bcb0c9e3d5d5@nixpkgs.nixlore.dev>
References: <321943@nixpkgs.nixlore.dev> <321943.patch.bcb0c9e3d5d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321943#discussion_r1650075405
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
> @@ -5,13 +5,13 @@ rustPlatform.buildRustPackage {
>  
>    # Latest stable version 0.1.0 has an ssh:// git URL in Cargo.lock,
>    # so use unstable for now
> -  version = "unstable-2023-11-14";
> +  version = "unstable-2024-06-14";

Unstable versions should include the last version the source commits are based on, check https://github.com/NixOS/nixpkgs/blob/31fcbf0c46c282ced203d0faff663e3fb87efac1/pkgs/README.md#package-naming .
