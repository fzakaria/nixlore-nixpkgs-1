From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2023-11-08
Date: Thu, 09 Nov 2023 10:41:51 +0000
Message-ID: <266445.rc1387817582@nixpkgs.nixlore.dev>
In-Reply-To: <266445.rc1387804866@nixpkgs.nixlore.dev>
References: <266445@nixpkgs.nixlore.dev> <266445.rc1387804866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266445#discussion_r1387817582
X-GitHub-Login: zzzsyyy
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

added to the commit message
