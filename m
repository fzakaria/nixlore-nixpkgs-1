From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Sat, 03 Feb 2024 23:25:11 +0000
Message-ID: <284507.rc1477139238@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#discussion_r1477139238
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -55,7 +53,6 @@ in
>  , cowsay
>  , hello
>    # Overridable configurations
> -, enableNvidiaContainerCli ? true
>    # --nvccli currently requires extra privileges:
>    # https://github.com/apptainer/apptainer/issues/1893#issuecomment-1881240800
>  , forceNvcCli ? false

THer'es a `nvidia-container-cli`-related option left, but we're deleting `libnvidia-container` which provides it? (I still suspect we shouldn't but I haven't looked into this in detail)
