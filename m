From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Wed, 20 Mar 2024 23:49:00 +0000
Message-ID: <297476.rc1533054546@nixpkgs.nixlore.dev>
In-Reply-To: <297476.rc1532327168@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.rc1532327168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1533054546
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libtool
> +  ];
> +
> +  cargoPatches = [
> +    ./cargo-lock.patch
> +  ];
> +
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

Does using `rustPlatform.bindgenHook` work?
