From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deliantra-server: mark broken
Date: Mon, 19 May 2025 15:54:02 +0000
Message-ID: <408754.rc2096044948@nixpkgs.nixlore.dev>
In-Reply-To: <408754.patch.b8a2f7fff97f@nixpkgs.nixlore.dev>
References: <408754@nixpkgs.nixlore.dev> <408754.patch.b8a2f7fff97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408754#discussion_r2096044948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/server.nix b/pkgs/games/deliantra/server.nix
> @@ -89,5 +89,6 @@ stdenv.mkDerivation rec {
>      ];
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ ToxicFrog ];
> +    broken = true; # Depends on pngnq

The dependency is not the reason it is broken, is it?
