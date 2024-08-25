From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_6_10.nvidia_x11_legacy390: compatible with kernel <= 6.10
Date: Sun, 25 Aug 2024 20:11:44 +0000
Message-ID: <337062.rc1730423504@nixpkgs.nixlore.dev>
In-Reply-To: <337062.patch.d7c59fc430bf@nixpkgs.nixlore.dev>
References: <337062@nixpkgs.nixlore.dev> <337062.patch.d7c59fc430bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337062#discussion_r1730423504
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -128,14 +128,33 @@ rec {
>    };
>  
>    # Last one supporting x86
> -  legacy_390 = generic {
> +  legacy_390 = let
> +  # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms

```suggestion
    # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms
```

Lets not get bonked by the code formatter
