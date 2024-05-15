From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 16:48:51 +0000
Message-ID: <311836.rc1601964089@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601226356@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601226356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601964089
X-GitHub-Login: Ericson2314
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

it unfortunately just checks that the variable is defined, not that the variable value is `y`.
