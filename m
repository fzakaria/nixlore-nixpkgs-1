From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.0.292 -> 0.1.3
Date: Wed, 25 Oct 2023 14:01:37 +0000
Message-ID: <263283.rc1371819399@nixpkgs.nixlore.dev>
In-Reply-To: <263283.rc1371792621@nixpkgs.nixlore.dev>
References: <263283@nixpkgs.nixlore.dev> <263283.rc1371792621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263283#discussion_r1371819399
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
> @@ -11,21 +11,17 @@
> [...]
> -    hash = "sha256-4D7p5ZMdyemDBaWcCO62bhuPPcIypegqP0YZeX+GJRQ=";
> +    repo = "ruff";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-hmjsr7Z5k0tX1e6IBYWufnQ4l7qebyqkRTuULmoHqvM=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;

Absolutely. Good call !
