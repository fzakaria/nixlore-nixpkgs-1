From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 27 Jul 2026 20:55:47 +0000
Message-ID: <375846.rc3660840055@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc3258261890@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc3258261890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3660840055
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +          type = lib.types.nullOr lib.types.path;
> +          default = null;
> +          description = "Path to a file containing the database password";
> +          example = "/run/secrets/rundeck-db-password";
> +        };
> +      };
> +
> +      settings = lib.mkOption {

Hi, @drupol 

I'll see about taking care of it this week.
I've already fixed quite a few of the requested items; there isn't much left.

Best Regards
