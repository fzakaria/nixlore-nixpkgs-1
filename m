From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Thu, 04 Jul 2024 14:29:11 +0000
Message-ID: <307601.rc1665790049@nixpkgs.nixlore.dev>
In-Reply-To: <307601.rc1665484055@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.rc1665484055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r1665790049
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,108 @@
> [...]
> +      ];
> +      default = "server";
> +      description = "Whether to use Hysteria as a client or a server.";
> +    };
> +
> +    configFile = lib.mkOption {
> +      default = null;
> +      type = lib.types.nullOr lib.types.path;

Does hysteria also work with json?
