From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Thu, 23 May 2024 14:01:25 +0000
Message-ID: <312811.rc1611757337@nixpkgs.nixlore.dev>
In-Reply-To: <312811.patch.e8c66dc41dd9@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.patch.e8c66dc41dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1611757337
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -43,6 +43,14 @@ let
>  
>      makeFlags = [
>        "OUTPUTDIR=." # src/libXNVCtrl
> +      "libXNVCtrl.a"
> +      "libXNVCtrl.so"

Since there's a merge conflict anyway, another nit: `makeTargets` is more explicit
