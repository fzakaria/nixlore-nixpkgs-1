From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 03 Jan 2025 12:20:02 +0000
Message-ID: <361759.rc1901735072@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1901671690@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1901671690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1901735072
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +      };
> +
> +      servers = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;
> +        description = ''
> +          The URLs of the GLPI servers to connect to.
> +        '';
> +        example = [ "https://glpi.example.com/inventory" ];

I mean the option itself, not just the example.
