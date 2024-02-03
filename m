From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sat, 03 Feb 2024 13:29:27 +0000
Message-ID: <284507.rc1477065538@nixpkgs.nixlore.dev>
In-Reply-To: <284507.rc1472312554@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev> <284507.rc1472312554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477065538
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -177,9 +173,7 @@ in
>      privileged-un-utils
>      squashfsTools # mksquashfs unsquashfs # Make / unpack squashfs image
>      squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
> -  ]
> -  ++ lib.optional enableNvidiaContainerCli nvidia-docker
> -  ;
> +  ];

There is also https://forums.developer.nvidia.com/t/what-is-unique-about-the-nvidia-container-runtime-does-cdi-replace-it/265975/5, that points to the "CDI completely replaces nvidia-container-runtime" direction too.
