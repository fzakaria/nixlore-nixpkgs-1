From: "MiaFoxcat" <MiaFoxcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Thu, 10 Jul 2025 10:13:30 +0000
Message-ID: <422943.rc2197245400@nixpkgs.nixlore.dev>
In-Reply-To: <422943.rc2188463643@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.rc2188463643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2197245400
X-GitHub-Login: MiaFoxcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -287,6 +287,43 @@ in
> [...]
> +            };
> +            serverRoles = lib.mkOption {
> +              type = lib.types.str;
> +              description = "Optionally restrict logins to a comma-separated list of role IDs";
> +            };
> +          };
> +        }
> +      );

https://github.com/NixOS/nixpkgs/pull/422943/files/b315a3402232d66b56c7b3bfdbbf4dbcba594b7e#r2197243195
