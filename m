From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 09:55:00 +0000
Message-ID: <296581.rc1527460723@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.129148256145@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.129148256145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527460723
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
> @@ -0,0 +1,21 @@
> +--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
> ++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
> +@@ -26,18 +26,6 @@
> + #include <stdbool.h>
> + #include <stdint.h>
> +
> +-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in

So now it's defined correctly?
