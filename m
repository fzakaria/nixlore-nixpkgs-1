From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Thu, 12 Dec 2024 11:06:04 +0000
Message-ID: <361759.rc1881860026@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1881860026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,96 @@
> [...]
> +      };
> +
> +      servers = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;
> +        description = ''
> +          The URLs of the GLPI servers to connect to.
> +        '';
> +        example = [ "http://glpi.example.com/inventory" ];

```suggestion
        example = [ "https://glpi.example.com/inventory" ];
```
