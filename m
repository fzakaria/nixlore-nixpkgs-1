From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Thu, 25 Jul 2024 22:40:14 +0000
Message-ID: <324127.rc1692228832@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1677017133@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1677017133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692228832
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,247 @@
> [...]
> +      serverName = mkOption {
> +        type = types.str;
> +        default = "immich";
> +        description = "The server name of the immich redis instance.";
> +      };
> +      port = mkOption {
> +        type = types.port;
> +        default = 6379;

Bummer, thanks for checking it out though.
