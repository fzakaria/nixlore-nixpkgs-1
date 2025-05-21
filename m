From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 14:55:40 +0000
Message-ID: <404891.rc2100512043@nixpkgs.nixlore.dev>
In-Reply-To: <404891.rc2100504956@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.rc2100504956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100512043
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

I have no idea what a useful example would look like here, to be honest. The config system is so underdocumented, it'll be hard to map to anything.
