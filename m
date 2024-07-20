From: "p4p4j0hn" <p4p4j0hn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcman: init at 0.4.3
Date: Sat, 20 Jul 2024 03:40:50 +0000
Message-ID: <278113.rc1685234475@nixpkgs.nixlore.dev>
In-Reply-To: <278113.patch.691e1d4517af@nixpkgs.nixlore.dev>
References: <278113@nixpkgs.nixlore.dev> <278113.patch.691e1d4517af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278113#discussion_r1685234475
X-GitHub-Login: p4p4j0hn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcman/package.nix b/pkgs/by-name/mc/mcman/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +, zstd
> +, stdenv
> +, darwin
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mcman";
> +  version = "0.4.3";

Update to version 0.4.5.
