From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] degit-rs: init at 0.1.3-unstable
Date: Wed, 14 May 2025 13:21:50 +0000
Message-ID: <406990.rc2088931544@nixpkgs.nixlore.dev>
In-Reply-To: <406990.r2840170089@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev> <406990.r2840170089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990#discussion_r2088931544
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/degit-rs/package.nix b/pkgs/by-name/de/degit-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cargoHash = "sha256-bUoZsXU7iWK7MZ/hXk1JNUX1hN88lrU1mc1rrYuiCYs=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  # skip test cases

Why ?
