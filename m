From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 29 Apr 2025 14:19:27 +0000
Message-ID: <388514.rc2066663771@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2066663771
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,125 @@
> [...]
> +                        description = "Interval (seconds) of the last temperatures to use to calculate the average temperature";
> +                      };
> +                      speedCurve = lib.mkOption {
> +                        default = [ ];
> +                        description = "How should the speed curve look like";
> +                        type = lib.types.listOf (
> +                          lib.types.submodule (
> +                            { options, ... }:

```suggestion
```
