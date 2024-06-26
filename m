From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtorrent: 0.9.8+date=2022-06-20 -> 0.9.8-unstable-2023-03-16; libtorrent: 0.13.8+date=2021-08-07 -> unstable-2023-03-16
Date: Wed, 26 Jun 2024 14:07:49 +0000
Message-ID: <322429.rc1654940505@nixpkgs.nixlore.dev>
In-Reply-To: <322429.rc1654837892@nixpkgs.nixlore.dev>
References: <322429@nixpkgs.nixlore.dev> <322429.rc1654837892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322429#discussion_r1654940505
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
> @@ -14,17 +14,18 @@
>  , xmlrpc_c
>  , zlib
>  , nixosTests
> +, unstableGitUpdater
>  }:
>  
>  stdenv.mkDerivation {

Done, also using `installManpage` instead of manually installing manpages and using a newer `rtorrent.rc-example` instead of the old one.
