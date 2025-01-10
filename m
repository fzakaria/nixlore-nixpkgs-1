From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 10 Jan 2025 10:46:40 +0000
Message-ID: <361759.rc1910196277@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1908312222@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1908312222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1910196277
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,91 @@
> [...]
> +        ""
> +        "# General configuration"
> +      ]
> +      ++ lib.mapAttrsToList (k: v: "${k} = ${formatValue v}") (
> +        lib.filterAttrs (k: _: k != "server") cfg.settings
> +      )
> +    else
> +      lib.mapAttrsToList (k: v: "${k} = ${formatValue v}") cfg.settings

Hi,

Everything is good according to you?

Best Regards
