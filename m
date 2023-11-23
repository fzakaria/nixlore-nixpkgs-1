From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Thu, 23 Nov 2023 00:06:11 +0000
Message-ID: <267335.rc1402813143@nixpkgs.nixlore.dev>
In-Reply-To: <267335.rc1402787138@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev> <267335.rc1402787138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#discussion_r1402813143
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -261,7 +261,9 @@ in {
>          ];
>          boot = {
>            blacklistedKernelModules = ["nouveau" "nvidiafb"];
> -          kernelModules = [ "nvidia-uvm" ];
> +          extraModprobeConfig = ''

Comments added
