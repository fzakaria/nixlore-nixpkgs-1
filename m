From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 16:14:10 +0000
Message-ID: <279011.rc1747386019@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1747362670@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1747362670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747386019
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +          user = cfg.user;
> +          group = config.users.users.${cfg.user}.group;
> +        };
> +      in
> +      {
> +        "/var/lib/gancio/user_locale".d = rules;
> +        "/var/lib/gancio/plugins".d = rules;
> +      };

Structured rules are preferred.
