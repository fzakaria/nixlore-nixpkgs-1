From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Thu, 16 Jan 2025 07:43:00 +0000
Message-ID: <374132.rc1917890446@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc1917301608@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc1917301608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917890446
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
> @@ -0,0 +1,100 @@
> [...]
> +              port
> +              str
> +            ])
> +          );
> +        options = {
> +          DISCORD_CLIENT_ID = mkOption {
> +            type = types.nullOr types.int;
> +            default = null;

I will have to verify this because I am not to sure if this would endup with runtime errors of it not being set, but the problem I run into is having a proper discord application to use for the test.
