From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Fri, 14 Jun 2024 15:36:09 +0000
Message-ID: <319400.rc1640004693@nixpkgs.nixlore.dev>
In-Reply-To: <319400.rc1637320193@nixpkgs.nixlore.dev>
References: <319400@nixpkgs.nixlore.dev> <319400.rc1637320193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319400#discussion_r1640004693
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -45,6 +45,20 @@ in
> [...]
> +          When enabled, the bootloader will show a menu allowing to select
> +          a generation to boot.
> +
> +          Disabling the prompt will not show the menu and always boot into
> +          the default boot entry regardless of timeout or configuration limit.
> +        '';
> +      };
> +

I'm okay with implementing this as a three-state thing and leave the default `null`. If @dasJ has no objections, I will update this PR.
