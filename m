From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avbroot: init at 3.4.0
Date: Thu, 18 Jul 2024 07:46:56 +0000
Message-ID: <325931.rc1682369172@nixpkgs.nixlore.dev>
In-Reply-To: <325931.patch.a23581706b0b@nixpkgs.nixlore.dev>
References: <325931@nixpkgs.nixlore.dev> <325931.patch.a23581706b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325931#discussion_r1682369172
X-GitHub-Login: SuperSandro2000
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

You need to commit the lockfile otherwise we trigger ifd
