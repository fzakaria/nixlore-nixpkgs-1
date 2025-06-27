From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.ioncube-loader: 13.0.2 -> 14.4.1
Date: Fri, 27 Jun 2025 05:37:46 +0000
Message-ID: <416750.rc2170833266@nixpkgs.nixlore.dev>
In-Reply-To: <416750.rc2170766813@nixpkgs.nixlore.dev>
References: <416750@nixpkgs.nixlore.dev> <416750.rc2170766813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416750#discussion_r2170833266
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ioncube-loader/default.nix b/pkgs/development/php-packages/ioncube-loader/default.nix
> @@ -1,51 +1,45 @@
> [...]
> -    };
> -    "x86_64-darwin" = {
> -      url = "https://web.archive.org/web/20240209234406/https://downloads.ioncube.com/loader_downloads/ioncube_loaders_mac_x86-64.tar.gz";
> -      sha256 = "sha256-bz2hQOaFbXePa8MhAZHESpZMRjjBH51IgvbR2EfBYMg=";
> -      prefix = "mac";
> -    };
> -  };
> +  filename = "ioncube_loader_${systemPrefix}_${phpVersion}${lib.optionalString php.ztsSupport "_ts"}.so";

What what ?
