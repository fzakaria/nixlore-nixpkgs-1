From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/opsdroid: init
Date: Fri, 02 Feb 2024 08:13:37 +0000
Message-ID: <274848.rc1475708185@nixpkgs.nixlore.dev>
In-Reply-To: <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev> <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848#discussion_r1475708185
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opsdroid.nix b/nixos/modules/services/networking/opsdroid.nix
> @@ -0,0 +1,56 @@
> [...]
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = yaml.type;
> +      default = {};
> +      description = lib.mdDoc ''
> +        Configuration for the Opsdroid bot framework.

```suggestion
        Configuration for the Opsdroid bot framework.
        
        See <https://docs.opsdroid.dev/en/stable/configuration.html> for more information.
```
