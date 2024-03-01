From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lwk: init at 0.3.0
Date: Fri, 01 Mar 2024 10:51:07 +0000
Message-ID: <292522.rc1508822625@nixpkgs.nixlore.dev>
In-Reply-To: <292522.patch.2b3750792b2e@nixpkgs.nixlore.dev>
References: <292522@nixpkgs.nixlore.dev> <292522.patch.2b3750792b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292522#discussion_r1508822625
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lw/lwk/package.nix b/pkgs/by-name/lw/lwk/package.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, rustPlatform, pkg-config, udev }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lwk";
> +  version = "0.2.0";
> +  cargoBuildFlags = "--bin lwk_cli";

nit: I would move this down to line 16 or so, simply because it's a bit obscured up here
