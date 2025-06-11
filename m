From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: gcc-xtensa
Date: Wed, 11 Jun 2025 13:57:42 +0000
Message-ID: <415588.c2962908867@nixpkgs.nixlore.dev>
In-Reply-To: <415588@nixpkgs.nixlore.dev>
References: <415588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415588#issuecomment-2962908867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo also has a cross compiler for xtensa:
https://github.com/gentoo/gentoo/blob/b1f1cd6caa02f211c5e5b2eedfcc80045c4b4f75/sys-devel/crosstool-ng/metadata.xml#L10
https://github.com/gentoo/crossdev

This looks similar to the pkgsCross from nix:
https://github.com/gentoo/crossdev/blob/d9d41ff1fc978d4bbc07b0ea3d53ef4a69d6f11e/README#L18-L26
so maybe that is a way to implement it if it can work that way.

I have no idea who manages these compiler related encounters, so I'm going to ping @leona-ya and @RossComputerGuy as release managers, who probably know more about where to go from here, be that pinging the people that could add this functionality, or closing this request as not planned.

EDIT:
Debian seems to have the enabled compiler in the repositories:
https://packages.debian.org/search?keywords=xtensa&searchon=names&suite=unstable&section=all

Also in the AUR, yet here, there is one more piece of the puzzle, which is missing in debian repositories:
https://aur.archlinux.org/packages/xtensa-esp32-elf-gcc
specific newlib dependency:
https://aur.archlinux.org/packages/xtensa-esp32-elf-newlib
