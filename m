From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 24 Jul 2025 08:29:01 +0000
Message-ID: <416148.rc2227827556@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2227720958@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2227720958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2227827556
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,529 @@
> [...]
> +      };
> +
> +      # this assumes that all domains are hosted by the same provider
> +      dnsProvider = lib.mkOption {
> +        type = nullOrOpt lib.types.str;
> +        default = null;
> +        description = ''
> +          The dnsProvider Traefik will request wildcard certificates from. See https://doc.traefik.io/traefik/https/acme/#providers

Added pretty markdown to the rest as well.
