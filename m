From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: add option enableTearFree
Date: Mon, 20 May 2024 13:27:00 +0000
Message-ID: <313105.rc1606780625@nixpkgs.nixlore.dev>
In-Reply-To: <313105.patch.51f847654a10@nixpkgs.nixlore.dev>
References: <313105@nixpkgs.nixlore.dev> <313105.patch.51f847654a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313105#discussion_r1606780625
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -453,6 +453,12 @@ in
>          description = "Contents of the first Monitor section of the X server configuration file.";
>        };
>  
> +      enableTearFree = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the TearFree option in the first Device section.";
> +      };

```suggestion
      enableTearFree = mkEnableOption "the TearFree option in the first Device section";
```
