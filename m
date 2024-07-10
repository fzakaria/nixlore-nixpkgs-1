From: "glukki" <glukki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Wed, 10 Jul 2024 23:08:32 +0000
Message-ID: <284135.rc1673153777@nixpkgs.nixlore.dev>
In-Reply-To: <284135.patch.b5e2cd7a6e77@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.patch.b5e2cd7a6e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1673153777
X-GitHub-Login: glukki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -93,7 +95,7 @@ in
>        machine.wait_for_unit("multi-user.target")
>  
>        machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
> -      machine.succeed("grep 'sort-key nixos' /boot/loader/entries/nixos-generation-1.conf")
> +      machine.succeed("grep 'sort-key nixor-default' /boot/loader/entries/nixos-generation-1.conf")

`nixoR-default` — typo?
