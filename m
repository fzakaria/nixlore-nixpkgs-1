From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-02-16
Date: Mon, 19 Feb 2024 06:18:59 +0000
Message-ID: <289516.rc1494057647@nixpkgs.nixlore.dev>
In-Reply-To: <289516.rc1493844174@nixpkgs.nixlore.dev>
References: <289516@nixpkgs.nixlore.dev> <289516.rc1493844174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289516#discussion_r1494057647
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -6,14 +6,14 @@ let
> [...]
>      variant = "lts";
>    };
>  
>    mainVariant = {
> -    version = "6.6.15";
> -    hash = "sha256-KHn4Ntm1QStgJRWzwmPYXEbEcuZcF4pWJ964wc6J2Wk=";
> +    version = "6.7.5";
> +    hash = "sha256-achx+rElMOdPUD0qU2TStrlJXZU71E89HVlM4tKf7WE=";

have checked the commits and compared the config file, there seems no new flags
