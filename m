From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sun, 17 Mar 2024 22:10:53 +0000
Message-ID: <290979.rc1527625459@nixpkgs.nixlore.dev>
In-Reply-To: <290979.patch.471ff2c33c99@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev> <290979.patch.471ff2c33c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#discussion_r1527625459
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -29,12 +29,30 @@ in
> [...]
> +          '';
> +        };
> +
> +        mount-nvidia-docker-1-directories = mkOption {
> +          default = true;
> +          type = types.bool;
> +          description = lib.mdDoc ''
> +            Mount nvidia-docker-1 directories on containers: /usr/local/nvidia/lib and /usr/local/nvidia/lib64.

Maybe a pointer as to why something so strange would ever be needed. E.g. I think you shared a link to that dockerfile from ollama before?
