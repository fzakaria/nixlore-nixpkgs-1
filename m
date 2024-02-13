From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: 5.3.1 -> 5.3.2
Date: Tue, 13 Feb 2024 07:23:25 +0000
Message-ID: <288319.rc1487328567@nixpkgs.nixlore.dev>
In-Reply-To: <288319.r1877019068@nixpkgs.nixlore.dev>
References: <288319@nixpkgs.nixlore.dev> <288319.r1877019068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288319#discussion_r1487328567
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
> @@ -13,16 +13,16 @@
> [...]
> -    rev = "0a07fd1b831bc9e9d34e474284430297b63446c7"; # no tag
> -    hash = "sha256-Jvxbdm9Swh8m03uZEMTkUhIHNfhE+N2a3w7j+liweKE=";
> +    rev = "3736d83ac0920de78ac82fe331bc6b16dc72b5cd"; # no tag
> +    hash = "sha256-3agUeAv6Nespn6GNw4wmy8HNPQ0VIgZAMnKiV/myKbA=";
>    };
>  
> -  cargoHash = "sha256-/84T7K6WUt2Bfx9qdZjyOHcJEGoquCfRX1ctQBuUjEc=";
> +  cargoHash = "sha256-66rkD4K55DLArn0a1QkxtbRCqkTxTTHPffIEeXOhQJE=";

Builds fail because this is wrong: https://github.com/NixOS/nixpkgs/pull/288319/checks?check_run_id=21485757847.
