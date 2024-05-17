From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Fri, 17 May 2024 17:08:14 +0000
Message-ID: <312253.rc1605330929@nixpkgs.nixlore.dev>
In-Reply-To: <312253.patch.21beeeb9b6e7@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev> <312253.patch.21beeeb9b6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#discussion_r1605330929
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -37,6 +37,16 @@
>          '';
>        };
>  
> +      nvidia-driver-path = lib.mkOption {
> +        type = with lib.types; nullOr path;
> +        default = null;
> +        description = ''
> +          Custom NVidia driver path for systems not using NixOS to setup NVidia drivers.

```suggestion
          Custom Nvidia driver path for systems not using NixOS to setup Nvidia drivers.
```
