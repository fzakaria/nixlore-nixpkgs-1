From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Wed, 07 Feb 2024 12:31:31 +0000
Message-ID: <286685.rc1481403084@nixpkgs.nixlore.dev>
In-Reply-To: <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1481403084
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/photonvision.nix b/nixos/modules/services/video/photonvision.nix
> @@ -0,0 +1,70 @@
> [...]
> +        default = pkgs.photonvision;
> +        defaultText = literalExpression "pkgs.photonvision";
> +        description = "The PhotonVision package to use.";
> +      };
> +
> +      openFirewall = mkOption {
> +        description = lib.mdDoc ''
> +          Whether to open the required firewall ports in the firewall.

```suggestion
          Whether to open the required ports in the firewall.
```
