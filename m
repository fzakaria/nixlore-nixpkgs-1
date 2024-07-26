From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Fri, 26 Jul 2024 05:54:41 +0000
Message-ID: <284135.rc1692546791@nixpkgs.nixlore.dev>
In-Reply-To: <284135.rc1673153777@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.rc1673153777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1692546791
X-GitHub-Login: Mic92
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

See https://github.com/NixOS/nixpkgs/commit/10f4b230b7a46f70444d5fe9036e9de490fb5e4d#diff-14341d580318ebe4f2ce22e4fc94c02f6a56229cdc7ae939728628a47b9e6b39R116
I also commented it in the test.
