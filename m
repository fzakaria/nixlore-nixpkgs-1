From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nvidia-ctk with nvidia-container-toolkit
Date: Fri, 14 Jun 2024 07:49:27 +0000
Message-ID: <317199.rc1639417534@nixpkgs.nixlore.dev>
In-Reply-To: <317199.patch.499c8c27aa1d@nixpkgs.nixlore.dev>
References: <317199@nixpkgs.nixlore.dev> <317199.patch.499c8c27aa1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317199#discussion_r1639417534
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -94,6 +94,8 @@
>             containerPath = "/usr/bin/nvidia-debugdump"; }
>           { hostPath = lib.getExe' nvidia-driver "nvidia-powerd";
>             containerPath = "/usr/bin/nvidia-powerd"; }
> +         { hostPath = lib.getExe' nvidia-driver "nvidia-ctk";

```suggestion
         { hostPath = lib.getExe' pkgs.nvidia-container-toolkit "nvidia-ctk";
```
