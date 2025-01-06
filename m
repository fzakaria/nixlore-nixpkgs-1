From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: fix build
Date: Mon, 06 Jan 2025 18:33:37 +0000
Message-ID: <368590.c2573683581@nixpkgs.nixlore.dev>
In-Reply-To: <368590@nixpkgs.nixlore.dev>
References: <368590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368590#issuecomment-2573683581
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally [prefer fetching](https://github.com/NixOS/nixpkgs/blob/c9e2c2014ce2f2c2fd12ef0b57bfd576ebcba9c1/pkgs/README.md#fetching-patches) external patches. Though, in this case, IMO, it would be cleaner to just use `env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types"` than patches from another downstream. Also there is already a single patch upstream: https://github.com/lxde/libfm/commit/fbcd183335729fa3e8dd6a837c13a23ff3271000
