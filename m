From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 27 Nov 2024 11:24:55 +0000
Message-ID: <332699.rc1860490274@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1858793123@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1858793123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1860490274
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/merchant.nix b/nixos/modules/services/finance/taler/merchant.nix
> @@ -0,0 +1,109 @@
> [...]
> +          # TODO: do we want this to be a sub-attribute or only define the merchant set of options here
> +          merchant = {
> +            DB = lib.mkOption {
> +              type = lib.types.str;
> +              internal = true;
> +              default = "postgres";
> +              description = "Plugin to use for the database.";
> +            };

It might be better to just set this as a non-internal enum.
