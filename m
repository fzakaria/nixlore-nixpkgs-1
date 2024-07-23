From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 23 Jul 2024 19:32:36 +0000
Message-ID: <327184.rc1688612418@nixpkgs.nixlore.dev>
In-Reply-To: <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1688612418
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
> @@ -0,0 +1,78 @@
> [...]
> +        '';
> +      };
> +
> +      extraArgs = lib.mkOption {
> +        type = with types; listOf str;
> +        default = [ ];
> +        description = ''List of extra arguments to be passed to goatcounter cli.
> +          See {command}`goatcounter help` for more information.

```suggestion
          See {command}`goatcounter help serve` for more information.
```
