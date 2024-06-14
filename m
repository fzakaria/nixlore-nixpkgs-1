From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Fri, 14 Jun 2024 09:37:22 +0000
Message-ID: <309969.rc1639558829@nixpkgs.nixlore.dev>
In-Reply-To: <309969.patch.c5a54c2d6b19@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev> <309969.patch.c5a54c2d6b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#discussion_r1639558829
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -2,13 +2,71 @@
> [...]
> +              DATA_DIR = "/path/to/data/directory";
> +
> +              // Additional options...
> +            };
> +          };
> +        }
> +      '';
> +    };

IMO `example` should be for the option itself, not the module.
