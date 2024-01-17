From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 14:59:00 +0000
Message-ID: <276866.rc1455787176@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453963420@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453963420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455787176
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +          }
> +        )
> +        job.repositories;
> +
> +  cfg = config.services.bupstash;
> +
> +  bupstash = "${cfg.package}/bin/bupstash";
> +  defaultUser = "bupstash-server";

I changed it to `defaultServerUser`
