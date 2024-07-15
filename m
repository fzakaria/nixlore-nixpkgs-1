From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 15 Jul 2024 00:05:03 +0000
Message-ID: <307068.rc1677233073@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1677210667@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1677210667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1677233073
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -344,7 +343,7 @@ in {
>      };
>  
>      enableTpm2 = mkOption {
> -      default = true;
> +      default = cfg.package.withTpm2Tss;

Yea, it's fixed with `defaultText`.
