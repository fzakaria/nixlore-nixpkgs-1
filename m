From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Wed, 07 Aug 2024 13:33:08 +0000
Message-ID: <332752.rc1707009017@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1705891339@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1705891339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1707009017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zopfli/default.nix b/pkgs/tools/compression/zopfli/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.unix;
>      license = licenses.asl20;
> +    mainProgram = "zopfli";

Doesn't really matter, we can just merge this as is.
