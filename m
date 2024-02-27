From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: improving documentation of logo option
Date: Tue, 27 Feb 2024 21:29:09 +0000
Message-ID: <283240.rc1505022596@nixpkgs.nixlore.dev>
In-Reply-To: <283240.patch.ec87671bd192@nixpkgs.nixlore.dev>
References: <283240@nixpkgs.nixlore.dev> <283240.patch.ec87671bd192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283240#discussion_r1505022596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -97,16 +96,17 @@ in
> [...]
>              url = "https://nixos.org/logo/nixos-hires.png";
>              sha256 = "1ivzgd7iz0i06y36p8m5w48fd8pjqwxhdaavc0pxs7w1g7mcy5si";
>            }
>          '';
>          description = lib.mdDoc ''
> -          Logo which is displayed on the splash screen.
> +          Logo which is displayed on the splash screen. Currently
> +          supports PNG file format only.

```suggestion
          Logo which is displayed on the splash screen.
          Currently supports PNG file format only.
```
lets make this easy readable
