From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Tue, 06 Feb 2024 01:30:44 +0000
Message-ID: <284507.rc1479120099@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1478877281@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1478877281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1479120099
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24189,11 +24189,10 @@ with pkgs;
> [...]
>  
>    nvidiaCtkPackages =
> -    callPackage ../applications/virtualization/nvidia-container-toolkit/packages.nix
> +    callPackage ../by-name/nv/nvidia-container-toolkit/packages.nix
>        { };
>    inherit (nvidiaCtkPackages)
>      nvidia-docker
> -    nvidia-podman

To be clear, I only suggested to keep `libnvidia-container`, not `nvidia-{docker,podman}`
