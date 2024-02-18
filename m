From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-02-16
Date: Sun, 18 Feb 2024 21:06:29 +0000
Message-ID: <289516.rc1493844174@nixpkgs.nixlore.dev>
In-Reply-To: <289516.patch.65706932e752@nixpkgs.nixlore.dev>
References: <289516@nixpkgs.nixlore.dev> <289516.patch.65706932e752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289516#discussion_r1493844174
X-GitHub-Login: Atemu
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

Have you checked for new config flags?
