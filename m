From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avbroot: init at 3.4.0
Date: Tue, 30 Jul 2024 14:03:02 +0000
Message-ID: <325931.rc1697024566@nixpkgs.nixlore.dev>
In-Reply-To: <325931.rc1682369172@nixpkgs.nixlore.dev>
References: <325931@nixpkgs.nixlore.dev> <325931.rc1682369172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325931#discussion_r1697024566
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "chenxiaolong";
> +    repo = "avbroot";
> +    rev = "v${version}";
> +    hash = "sha256-RoeanW4vCFm7TCr8T8akNnDI10gqXsMjqq39Y/7LL9o=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

Either way, I've fixed this. Please give it a review again if you have the time :)
