From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing JOE, the fully functional text editor, on macOS
Date: Tue, 08 Oct 2024 09:38:53 +0000
Message-ID: <346118.rc1791550692@nixpkgs.nixlore.dev>
In-Reply-To: <346118.rc1790941028@nixpkgs.nixlore.dev>
References: <346118@nixpkgs.nixlore.dev> <346118.rc1790941028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346118#discussion_r1791550692
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joe/macos-fix.patch b/pkgs/by-name/jo/joe/macos-fix.patch
> @@ -0,0 +1,11 @@
> +diff -Naru i/joe/tty.c w/joe/tty.c
> +--- ./joe/tty.c	2018-01-10 17:28:34
> ++++ ../joe-i-4.6/joe/tty.c	2024-10-02 14:08:22
> +@@ -6,6 +6,7 @@
> +  *	This file is part of JOE (Joe's Own Editor)
> +  */
> + #include "types.h"
> ++#include <util.h>

this seems to go against your previous review of "not making the patch optional", doesn't it?
