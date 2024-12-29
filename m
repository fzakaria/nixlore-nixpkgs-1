From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sun, 29 Dec 2024 13:33:05 +0000
Message-ID: <369113.rc1899132723@nixpkgs.nixlore.dev>
In-Reply-To: <369113.patch.c81e338769c8@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev> <369113.patch.c81e338769c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#discussion_r1899132723
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +      xwayland.enable = lib.mkEnableOption "Xwayland support for cosmic-comp" // {
> +        default = true;
> +      };
> +    };
> +
> +    environment.cosmic.excludePackages = lib.mkOption {
> +      description = "List of COSMIC packages to exclude from the default environment";

```suggestion
      description = "List of COSMIC packages to exclude from the default environment.";
```
