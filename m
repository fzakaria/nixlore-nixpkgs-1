From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foundationdb: move to pkgs/by-name
Date: Wed, 04 Jun 2025 18:19:34 +0000
Message-ID: <396805.rc2127184593@nixpkgs.nixlore.dev>
In-Reply-To: <396805.patch.17d089705092@nixpkgs.nixlore.dev>
References: <396805@nixpkgs.nixlore.dev> <396805.patch.17d089705092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396805#discussion_r2127184593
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

Can you please explain why you removed this? It was done in the "move to by-name" commit with no further explanation.
