From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sun, 29 Dec 2024 13:38:46 +0000
Message-ID: <369113.rc1899133653@nixpkgs.nixlore.dev>
In-Reply-To: <369113.patch.c81e338769c8@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev> <369113.patch.c81e338769c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#discussion_r1899133653
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +          If you must instantiate your own `pkgs`, then please include the overlay from the NixOS COSMIC flake
> +          when instantiating `pkgs` and be aware that the `nixpkgs.config` and `nixpkgs.overlays` options will
> +          not function for any NixOS modules.
> +
> +          Note that the COSMIC packages in Nixpkgs are still largely broken as of 2024-10-16 and will not be
> +          usable for having a fully functional COSMIC desktop environment. The overlay is therefore necessary.
> +        '';

```suggestion
```
This isn't applicable in Nixpkgs. It's also up to you to fix the bugs that this assertion tries to warn users about.
