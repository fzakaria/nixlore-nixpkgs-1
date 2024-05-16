From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 14:44:19 +0000
Message-ID: <311836.rc1603513135@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601225818@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601225818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1603513135
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/include/no-perms.patch b/pkgs/os-specific/bsd/openbsd/pkgs/include/no-perms.patch
> @@ -0,0 +1,12 @@
> [...]
> +index a2d539f1c3b..c256c2e2b43 100644
> +--- a/include/Makefile
> ++++ b/include/Makefile
> +@@ -109,7 +109,6 @@ includes:
> + 		echo installing in ${.CURDIR}/$$i; \
> + 		cd ${.CURDIR}/$$i && ${RUN_MAKE}; \
> + 	done
> +-	chown -RP ${BINOWN}:${BINGRP} ${DESTDIR}/usr/include

fixed
