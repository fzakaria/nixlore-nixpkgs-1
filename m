From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Wed, 20 Mar 2024 15:58:58 +0000
Message-ID: <297476.rc1532362361@nixpkgs.nixlore.dev>
In-Reply-To: <297476.rc1532316722@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.rc1532316722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1532362361
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    automake
> +    clang
> +    libclang
> +    libtool
> +  ];
> +
> +  cargoPatches = [
> +    ./cargo-lock.patch

Thanks! Changed it over to a lockfile
