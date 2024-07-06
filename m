From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Sat, 06 Jul 2024 22:11:27 +0000
Message-ID: <320060.rc1667461895@nixpkgs.nixlore.dev>
In-Reply-To: <320060.rc1655480820@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.rc1655480820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1667461895
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  fetchFromGitHub,
> +  pnpm,
> +  nodejs,
> +}: let
> +  pname = "homebox";
> +  version = "0.10.3";
> +  src = fetchFromGitHub {
> +    owner = "hay-kot";

switched to sysadminsmedia. Seems they're here to stay.
