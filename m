From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Mon, 27 Nov 2023 16:28:09 +0000
Message-ID: <261378.rc1406428923@nixpkgs.nixlore.dev>
In-Reply-To: <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1406428923
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,78 @@
> [...]
> +                  :::
> +                '';
> +              };
> +            };
> +          };
> +        };
> +        default = {};
> +        description = lib.mdDoc "Settings for the auto-epp application";

```suggestion
        description = lib.mdDoc ''
          Settings for the auto-epp application.
          See upstream example: <https://github.com/jothi-prasath/auto-epp/blob/${cfg.package.src.rev}/sample-auto-epp.conf>
        '';
```
