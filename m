From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 11:09:52 +0000
Message-ID: <367042.rc1894603842@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894596949@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894603842
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-sZDkvIVFCilXNRhoeGudoPE+/62yIMElFoOx+XESWOA=";
> +  };
> +
> +  cargoHash = "sha256-owXHTMf7aI/QHUCls0udzpPXTCqB5urMPvrMBtQFCXM=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

> Nix-update supports updating cargoHash

OK, thanks. For the current version, I'll leave it as is and include nix-update when the next package update hits.
