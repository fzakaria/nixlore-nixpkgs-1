From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foundationdb: move to pkgs/by-name
Date: Wed, 10 Sep 2025 06:15:37 +0000
Message-ID: <396805.rc2335667553@nixpkgs.nixlore.dev>
In-Reply-To: <396805.rc2127184593@nixpkgs.nixlore.dev>
References: <396805@nixpkgs.nixlore.dev> <396805.rc2127184593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396805#discussion_r2335667553
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
> @@ -1,178 +0,0 @@
> [...]
> -  msgpack-cxx,
> -  toml11,
> -  jemalloc,
> -  doctest,
> -
> -  gccStdenv,
> -  llvmPackages,
> -  useClang ? false,

Bump.
