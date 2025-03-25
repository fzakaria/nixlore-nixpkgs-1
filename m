From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init Modular Portable Service Layer, proof of concept
Date: Tue, 25 Mar 2025 12:59:14 +0000
Message-ID: <267111.rc2012039391@nixpkgs.nixlore.dev>
In-Reply-To: <267111.rc1723206521@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev> <267111.rc1723206521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111#discussion_r2012039391
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/abstract/instance/generic.nix b/nixos/modules/services/abstract/instance/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +        type = types.listOf pathOrStr;
> +        description = ''
> +          Arguments to pass to the {option}`daemon.process`.
> +        '';
> +        default = config.args;
> +        defaultText = literalExpression "config.args";
> +      };
> +    };

Right. We have the `undaemonize` package to deal with the old stuff.
