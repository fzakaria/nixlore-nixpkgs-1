From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sun, 29 Jun 2025 12:12:40 +0000
Message-ID: <416148.rc2173738036@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172165673@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172165673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2173738036
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        };
> +        log = {
> +          level = "INFO";
> +          format = "common";
> +        };
> +        certificatesResolvers = {
> +          letsencrypt = {
> +            acme =

wouldn't the implication assertion handle this properly?
