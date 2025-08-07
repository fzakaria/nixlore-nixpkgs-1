From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 07 Aug 2025 09:04:15 +0000
Message-ID: <416148.rc2259637240@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2258858026@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2258858026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2259637240
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,30 @@
> [...]
> +      pangolinEnvironmentFile = "/etc/nixos/secrets/pangolin.env";
> +    };
> +  };
> +  # Traefik will throw an error after startup:
> +  # ERR Unable to obtain ACME certificate for domains error ..
> +  # since nixos.org does not have the correct DNS record.
> +  # This test will be expanded in te future to be more
> +  # comprehensive and work with services.Newt

Full rewrite incoming :)
