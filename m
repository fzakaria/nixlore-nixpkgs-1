From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init module
Date: Mon, 03 Mar 2025 00:01:18 +0000
Message-ID: <338059.rc1976753501@nixpkgs.nixlore.dev>
In-Reply-To: <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev> <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059#discussion_r1976753501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -0,0 +1,112 @@
> [...]
> +    };
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        Path to a LACT `config.yaml`. Mutually exclusive with the `settings` option.
> +
> +        It is recommended to run the LACT GUI, generate your configuration there,

```suggestion
        It is recommended to run the LACT GUI to generate the settings and then copy them over to this option.
```
