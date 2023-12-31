From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Sun, 31 Dec 2023 03:02:31 +0000
Message-ID: <261139.rc1438791416@nixpkgs.nixlore.dev>
In-Reply-To: <261139.patch.4c1d5da1b298@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.patch.4c1d5da1b298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438791416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -1,61 +1,127 @@
> [...]
> +, pango
> +, npm-lockfile-fix
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  electron = electron-bin;
> +in

Whats the reason behind this?
