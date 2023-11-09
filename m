From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2023-11-08
Date: Thu, 09 Nov 2023 10:30:43 +0000
Message-ID: <266445.rc1387804866@nixpkgs.nixlore.dev>
In-Reply-To: <266445.patch.c7b6b8f62991@nixpkgs.nixlore.dev>
References: <266445@nixpkgs.nixlore.dev> <266445.patch.c7b6b8f62991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266445#discussion_r1387804866
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -44,9 +44,9 @@ let
> [...]
>        WINESYNC = module;
>  
> -      # Preemptive Full Tickless Kernel at 500Hz
> -      HZ = freeform "500";
> -      HZ_500 = yes;
> +      # Preemptive Full Tickless Kernel at 250Hz
> +      HZ = freeform "250";
> +      HZ_250 = yes;

Could you add a note to the commit message why this was done?
