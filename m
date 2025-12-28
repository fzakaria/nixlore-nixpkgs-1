From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Sun, 28 Dec 2025 14:45:28 +0000
Message-ID: <396595.rc2649743221@nixpkgs.nixlore.dev>
In-Reply-To: <396595.rc2030205904@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.rc2030205904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2649743221
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -417,6 +434,11 @@ in
>            '';
>          }
>        ];
> +
> +    nixpkgs.config.allowUnfreePredicate = lib.mkIf (

Agreed, lets pull typing work out into it's own pull request.
