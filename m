From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spacetimedb: init module
Date: Sun, 03 Aug 2025 11:51:11 +0000
Message-ID: <393205.rc2249942648@nixpkgs.nixlore.dev>
In-Reply-To: <393205.rc2237440136@nixpkgs.nixlore.dev>
References: <393205@nixpkgs.nixlore.dev> <393205.rc2237440136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393205#discussion_r2249942648
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/spacetimedb.nix b/nixos/modules/services/databases/spacetimedb.nix
> @@ -0,0 +1,256 @@
> [...]
> +
> +      forceSSL = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Whether or not to force the use of SSL.";
> +      };
> +
> +      useACMEHost = lib.mkOption {

This refers to [services.nginx.virtualHosts.<name>.useACMEHost](https://search.nixos.org/options?channel=unstable&show=services.nginx.virtualHosts.%3Cname%3E.useACMEHost&from=0&size=50&sort=relevance&type=packages&query=useacmehost). I know there is a way to refer to another option but I don't remember how to do it.
