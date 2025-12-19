From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 19 Dec 2025 00:05:55 +0000
Message-ID: <423867.rc2633085264@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2535323249@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2535323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2633085264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,729 @@
> [...]
> +            SyslogIdentifier = "dawarich-init-dirs";
> +            # System Call Filtering
> +            SystemCallFilter = [ "~@resources" ] ++ systemCallFilter;
> +          }
> +          // cfgService;
> +
> +          after = [ "network.target" ];
> +        };

Yeah, I don't think it can do that.
