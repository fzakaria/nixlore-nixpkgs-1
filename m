From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Sat, 16 Nov 2024 02:13:36 +0000
Message-ID: <355785.rc1844849393@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1844845086@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1844845086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1844849393
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +            Configuration for Porn-Vault. The attributes are serialized to JSON in config.json.
> +
> +            See https://gitlab.com/porn-vault/porn-vault/-/blob/dev/config.example.json
> +          '';
> +          default = defaultConfig;
> +          apply = lib.recursiveUpdate defaultConfig;
> +        };
> +      };

I believe it's nice to let people disable the nix-managed settings if they want tbh. I've just force-pushed a fix that makes settings.enable true by default tho!
