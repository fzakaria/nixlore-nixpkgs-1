From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:10:29 +0000
Message-ID: <276866.rc1455815095@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453860157@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453860157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455815095
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                  Additional options passed to `bupstash put`.
> +                '';
> +              };
> +            };
> +
> +            config = {
> +              extraOptions = builtins.map (pattern: "--exclude '${pattern}'") config.excludes;
> +            };

Done
