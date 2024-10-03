From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Fix shellcheck issues
Date: Thu, 03 Oct 2024 10:35:31 +0000
Message-ID: <346131.rc1786000516@nixpkgs.nixlore.dev>
In-Reply-To: <346131.rc1785998309@nixpkgs.nixlore.dev>
References: <346131@nixpkgs.nixlore.dev> <346131.rc1785998309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346131#discussion_r1786000516
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -157,9 +159,11 @@ let
>        # Kill signal handling means systemd-nspawn will pass a system-halt signal
>        # to the container systemd when it receives SIGTERM for container shutdown;
>        # containerInit and stage2 have to handle this as well.
> +      # TODO: fix shellcheck issue properly
> +      # shellcheck disable=SC2086

Yeah, I still want to fix it properly, but that will take more effort.
