From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Mon, 22 Jul 2024 19:33:27 +0000
Message-ID: <324911.rc1687052392@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1686399504@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1686399504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1687052392
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -264,6 +268,38 @@ def get_profiles() -> list[str]:
>      else:
>          return []
>  
> +def patch_xen_cfg() -> None:

I think something like `nixos/modules/system/boot/loader/systemd-boot/xen.py` might make more sense?
