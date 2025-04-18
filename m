From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Fri, 18 Apr 2025 21:26:47 +0000
Message-ID: <388855.rc2051142682@nixpkgs.nixlore.dev>
In-Reply-To: <388855.rc1988490223@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.rc1988490223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2051142682
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
> @@ -2,43 +2,77 @@
> [...]
> -  libopcodes_2_38,
> -  autoreconfHook,
> +  libbfd,
> +  libopcodes,
> +  libotf2,
>  }:
>  
>  stdenv.mkDerivation rec {

Resolved
