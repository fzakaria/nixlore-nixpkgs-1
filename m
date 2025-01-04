From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha: 0.20.3 -> 1.9.5; nezha-agent: 0.20.5 -> 1.9.2; nixos/nezha-agent: refactor
Date: Sat, 04 Jan 2025 11:59:14 +0000
Message-ID: <361515.rc1903087904@nixpkgs.nixlore.dev>
In-Reply-To: <361515.patch.91ea1cdcd1a1@nixpkgs.nixlore.dev>
References: <361515@nixpkgs.nixlore.dev> <361515.patch.91ea1cdcd1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361515#discussion_r1903087904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
> @@ -2,25 +2,84 @@
> [...]
>  
> -buildGoModule rec {
> +let
>    pname = "nezha";
> -  version = "0.20.13";
> +  version = "1.5.6";
> +
> +  fontendName = lib.removePrefix "nezha-theme-";

missing "r" in frontend?
