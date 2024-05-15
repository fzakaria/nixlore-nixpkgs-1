From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:51:31 +0000
Message-ID: <311836.rc1601226356@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601226356
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/disable-librebuild.patch b/pkgs/os-specific/bsd/openbsd/pkgs/libc/disable-librebuild.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 4bb4b67fcbb..1c8a8e08e60 100644
> +--- a/lib/libc/Makefile
> ++++ b/lib/libc/Makefile
> +@@ -6,7 +6,6 @@
> + .include <bsd.own.mk>
> +
> + LIB=c
> +-LIBREBUILD=y

We can't override this from the make command line?
