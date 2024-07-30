From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/{docker,podman}: update nvidia-ctk warning
Date: Tue, 30 Jul 2024 12:18:11 +0000
Message-ID: <330617.rc1696865129@nixpkgs.nixlore.dev>
In-Reply-To: <330617.patch.3d2a21eddf2b@nixpkgs.nixlore.dev>
References: <330617@nixpkgs.nixlore.dev> <330617.patch.3d2a21eddf2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330617#discussion_r1696865129
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -69,7 +69,7 @@ in
>          type = types.bool;
>          default = false;
>          description = ''
> -          **Deprecated**, please use virtualisation.containers.cdi.dynamic.nvidia.enable instead.
> +          **Deprecated**, please use hardware.nvidia-container-toolkit.enable instead.

```suggestion
          **Deprecated**, please use {option}`hardware.nvidia-container-toolkit.enable` instead.
```

IIRC this is how you cross-reference options in the manual
