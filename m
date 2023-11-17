From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusbsio: Add darwin support
Date: Fri, 17 Nov 2023 01:17:49 +0000
Message-ID: <267466.rc1396560695@nixpkgs.nixlore.dev>
In-Reply-To: <267466.rc1395866933@nixpkgs.nixlore.dev>
References: <267466@nixpkgs.nixlore.dev> <267466.rc1395866933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267466#discussion_r1396560695
X-GitHub-Login: frogamic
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

Thanks for the suggestion, I didn't know about `makeFlags`. I will try it out
