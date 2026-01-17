From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Sat, 17 Jan 2026 17:26:24 +0000
Message-ID: <374132.rc2701296088@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc1917301608@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc1917301608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r2701296088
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

It does thank you, I have fixed this.
