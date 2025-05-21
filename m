From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 15:15:00 +0000
Message-ID: <404891.rc2100554266@nixpkgs.nixlore.dev>
In-Reply-To: <404891.rc2100504956@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.rc2100504956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100554266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,242 @@
> [...]
> +        type = types.str;
> +        description = "OpenCloud data directory.";
> +      };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.attrsOf settingsFormat.type;
> +        default = { };
> +        description = ''

Maybe then we should store it in /var/lib/opencloud?
