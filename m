From: "jaki161" <jaki161@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious-router: init module
Date: Fri, 29 Mar 2024 09:13:44 +0000
Message-ID: <299866.rc1544270573@nixpkgs.nixlore.dev>
In-Reply-To: <299866.rc1544191832@nixpkgs.nixlore.dev>
References: <299866@nixpkgs.nixlore.dev> <299866.rc1544191832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299866#discussion_r1544270573
X-GitHub-Login: jaki161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/invidious-router.nix b/nixos/modules/services/misc/invidious-router.nix
> @@ -0,0 +1,121 @@
> [...]
> +            enabled = true;
> +            qty_of_top_results = 3;
> +          };
> +          minimum_ratio = 0.2;
> +          remove_no_ratio = true;
> +          text_not_present = "YouTube is currently trying to block Invidious instances";
> +        };
> +      };

I'm aware of that, thats actually my intention. The default is invidious-routers default config which is generated if no config is provided. If you'd want to tweak this, you'd need to provide the whole config, that's true, but providing a sane default (invidious-routers default config) seems bettter than no default (and I'm too lazy to explicitly declare every configuration option).
