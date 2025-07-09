From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-kde-theme: update to 20220823-unstable-2023-07-15
Date: Wed, 09 Jul 2025 05:36:22 +0000
Message-ID: <423691.rc2194059759@nixpkgs.nixlore.dev>
In-Reply-To: <423691.rc2193988830@nixpkgs.nixlore.dev>
References: <423691@nixpkgs.nixlore.dev> <423691.rc2193988830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423691#discussion_r2194059759
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-kde-theme/package.nix b/pkgs/by-name/ma/materia-kde-theme/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "materia-kde-theme";
> -  version = "20220714";
> +  version = "20220823+unstable-2023-07-15";

Is there an established convention for combining version identifiers? In this case `+` was *very* intentional, to me, this means "and".

I know that out-of-tree repos/flakes use `+`, for example combining a date with the git rev. Hyprland and is one example.
