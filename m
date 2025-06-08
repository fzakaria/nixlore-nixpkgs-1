From: "e042" <e042@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Sun, 08 Jun 2025 18:59:21 +0000
Message-ID: <415055.rc2134799375@nixpkgs.nixlore.dev>
In-Reply-To: <415055.rc2134767782@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.rc2134767782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2134799375
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,203 @@
> [...]
> +      };
> +    };
> +
> +  config = lib.mkIf cfg.enable {
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      group = cfg.group;
> +    };

Changed and noted, thanks for the advice
