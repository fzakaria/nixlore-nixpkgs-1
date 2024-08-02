From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 13:15:15 +0000
Message-ID: <330917.rc1701834781@nixpkgs.nixlore.dev>
In-Reply-To: <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.patch.215f790d4be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701834781
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,311 @@
> [...]
> +  ...
> +}@args:
> +
> +let
> +  cachyPatches = fetchFromGitHub {
> +    owner = "CachyOS";
> +    repo = "kernel-patches";
> +    rev = "04fb9178158a7714aeb908c7a5310c4e0d6ea4b6";

Add a comment here like, "when updating this package, make sure to account for important config changes in https://github.com/CachyOS/linux-cachyos/blob/master/linux-cachyos/config as well"
