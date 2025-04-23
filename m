From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 13:04:28 +0000
Message-ID: <399404.rc2056010611@nixpkgs.nixlore.dev>
In-Reply-To: <399404.patch.208d7865152c@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev> <399404.patch.208d7865152c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#discussion_r2056010611
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-ETFaCu+6Ar7tEeRCbTbesEqx9BdztSvPXB7Dc5KGIx0=";
> +
> +  YARN_ZIP_SUPPORTED_CACHE_VERSION = berryCacheVersion;
> +
> +  LIBZIP_SYS_USE_PKG_CONFIG = 1;

Shouldn't this go into an `env = {}` block?
