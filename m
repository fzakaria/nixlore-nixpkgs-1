From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Thu, 06 Mar 2025 10:16:11 +0000
Message-ID: <379091.rc1983081306@nixpkgs.nixlore.dev>
In-Reply-To: <379091.rc1948080484@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev> <379091.rc1948080484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#discussion_r1983081306
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
> @@ -2,7 +2,7 @@
>  
>  { lib, fetchFromGitHub
>  , cmake, ninja, python3, openjdk, mono, pkg-config
> -, msgpack-cxx, toml11, jemalloc, doctest
> +, msgpack-cxx, toml11, jemalloc, doctest, zlib

Adding an initial nixfmt commit before changes
