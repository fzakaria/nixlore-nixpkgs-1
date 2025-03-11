From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Tue, 11 Mar 2025 06:28:18 +0000
Message-ID: <388855.rc1988490223@nixpkgs.nixlore.dev>
In-Reply-To: <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.patch.6a640f04c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r1988490223
X-GitHub-Login: Sigmanificient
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

Can you make the derivation use `finalAttrs`?
