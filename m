From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 18:55:39 +0000
Message-ID: <404891.rc2100961805@nixpkgs.nixlore.dev>
In-Reply-To: <404891.rc2100504956@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.rc2100504956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100961805
X-GitHub-Login: K900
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

There can be an example, it's just not a very useful one unless you already understand the config system, at which point you probably don't need an example.
