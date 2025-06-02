From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: switch to UKI from bzImage
Date: Mon, 02 Jun 2025 08:08:46 +0000
Message-ID: <413077.c2929337023@nixpkgs.nixlore.dev>
In-Reply-To: <413077@nixpkgs.nixlore.dev>
References: <413077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413077#issuecomment-2929337023
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently using the "kernel" specified in Bootspec v1 ([here](https://github.com/NixOS/rfcs/blob/c655bdaab40f7a467f75dbb5af4325d991874e44/rfcs/0125-bootspec.md?plain=1#L131-L132)), which is a bzImage.

https://github.com/NixOS/nixpkgs/blob/6425d59fb218d41e9e8cf9d400524a9756917d34/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L196-L202
