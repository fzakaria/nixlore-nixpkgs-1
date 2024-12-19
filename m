From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 19 Dec 2024 22:14:45 +0000
Message-ID: <347818.rc1893207964@nixpkgs.nixlore.dev>
In-Reply-To: <347818.rc1892301086@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev> <347818.rc1892301086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#discussion_r1893207964
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/bonsaid.nix b/nixos/modules/services/desktops/bonsaid.nix
> @@ -0,0 +1,163 @@
> [...]
> +            }
> +          ];
> +        }
> +      ];
> +    };
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      default =

applied the latter fix
