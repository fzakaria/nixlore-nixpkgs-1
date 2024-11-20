From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Wed, 20 Nov 2024 00:56:39 +0000
Message-ID: <355785.rc1849353828@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1847711433@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1847711433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1849353828
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +            See https://gitlab.com/porn-vault/porn-vault/-/blob/dev/config.example.json
> +          '';
> +          default = defaultConfig;
> +          apply = lib.recursiveUpdate defaultConfig;
> +        };
> +      };
> +    };
> +  };

Done
