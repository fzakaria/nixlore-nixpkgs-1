From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grav: init at 1.7.48 (also add service module)
Date: Tue, 31 Dec 2024 13:24:20 +0000
Message-ID: <361808.rc1900111973@nixpkgs.nixlore.dev>
In-Reply-To: <361808.patch.af031b38b94f@nixpkgs.nixlore.dev>
References: <361808@nixpkgs.nixlore.dev> <361808.patch.af031b38b94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361808#discussion_r1900111973
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
> @@ -0,0 +1,330 @@
> [...]
> +            fi
> +            setPermits $systemConfigDir
> +          '';
> +        };
> +      };
> +    };
> +
> +    users.users.grav = {

Can't we use systemd's dynamicUser directive ?
