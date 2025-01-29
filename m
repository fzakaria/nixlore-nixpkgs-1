From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-gg: init at 0.1.1
Date: Wed, 29 Jan 2025 03:44:27 +0000
Message-ID: <374196.rc1933226146@nixpkgs.nixlore.dev>
In-Reply-To: <374196.rc1932995419@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev> <374196.rc1932995419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196#discussion_r1933226146
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-gg/package.nix b/pkgs/by-name/ca/cargo-gg/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "stephen";
> +    repo = "cargo-gg";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-SnxMY8HDVIVp6zNGFiGZDJK0B76rktKhOw/Xtad96SA=";
> +  };
> +
> +  cargoHash = "sha256-WVjM7z6blk4CBO3FpzXfiiopu/lsTnzt2XnreLizMKM=";
> +

Afraid it is not, as cargo-gg is a wrapper for cargo (and thus `cargo-gg --version` returns cargo's version)
