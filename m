From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Thu, 23 May 2024 23:02:14 +0000
Message-ID: <312811.rc1612444898@nixpkgs.nixlore.dev>
In-Reply-To: <312811.rc1611757337@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.rc1611757337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1612444898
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

Hm, I was sure I saw the attribute being used somewhere, but I don't see any mentions in `pkgs/stdenv/generic/setup.sh` so I must be wrong
