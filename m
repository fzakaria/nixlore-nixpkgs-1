From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusbsio: Add darwin support
Date: Thu, 16 Nov 2023 15:08:29 +0000
Message-ID: <267466.rc1395866933@nixpkgs.nixlore.dev>
In-Reply-To: <267466@nixpkgs.nixlore.dev>
References: <267466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267466#discussion_r1395866933
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/makefile.patch b/pkgs/development/libraries/libusbsio/makefile.patch
> @@ -0,0 +1,23 @@
> +diff -u a/makefile b/makefile
> +--- a/makefile	2023-11-15 00:58:47.844331932 +1100
> ++++ b/makefile	2023-11-15 01:02:29.176079911 +1100
> +@@ -6,8 +6,8 @@
> + #  NXP USBSIO Library Makefile
> + # 
> + 
> +-CC = gcc

Wouldn't setting `"CC=${stdenv.cc.targetPrefix}cc"` in `makeFlags` be enough?
