From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goocanvas: unbreak GCC 14, modernize
Date: Mon, 31 Mar 2025 00:22:01 +0000
Message-ID: <394462.c2764830584@nixpkgs.nixlore.dev>
In-Reply-To: <394462@nixpkgs.nixlore.dev>
References: <394462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394462#issuecomment-2764830584
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I add env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion"; to pkgs/top-level/perl-packages.nix line 11044, the Perl Packages build as well :)

It still fails with `goocanvasitemsimple.c:1483:15: error: assignment to 'GooCanvasItemModelSimple *' {aka 'struct _GooCanvasItemModelSimple *'} from incompatible pointer type 'GooCanvasItemModel *' {aka 'struct _GooCanvasItemModel *'}` for me
