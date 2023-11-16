From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: allow for bootspec-less generations
Date: Thu, 16 Nov 2023 23:53:34 +0000
Message-ID: <267985.rc1396510650@nixpkgs.nixlore.dev>
In-Reply-To: <267985.patch.81e378618e3f@nixpkgs.nixlore.dev>
References: <267985@nixpkgs.nixlore.dev> <267985.patch.81e378618e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267985#discussion_r1396510650
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -16,6 +16,8 @@ let
>  
>      systemd = config.systemd.package;
>  
> +    synthesize = pkgs.bootspec;

nit: `bootspec-tools`
