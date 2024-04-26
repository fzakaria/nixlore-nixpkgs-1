From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 12:11:22 +0000
Message-ID: <306767.rc1580939820@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc1580864873@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc1580864873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580939820
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +, pkgsi686Linux # SDL2 and zlib
> +
> +, pkg-config
> +, python3
> +}: let
> +  shortrev = builtins.substring 0 9 rev;
> +in stdenv_32bit.mkDerivation rec {

Actually, after moving rev and hash to the fetcher, I needed it.
