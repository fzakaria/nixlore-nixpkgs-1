From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: fix libdir path in pkgconfig file
Date: Wed, 31 Jul 2024 08:24:39 +0000
Message-ID: <331092.rc1698106288@nixpkgs.nixlore.dev>
In-Reply-To: <331092.rc1697163863@nixpkgs.nixlore.dev>
References: <331092@nixpkgs.nixlore.dev> <331092.rc1697163863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331092#discussion_r1698106288
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pdal/pdal.pc.in.patch b/pkgs/development/libraries/pdal/pdal.pc.in.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 6885221cacc8..a07ee82cea68 100644
> +--- a/apps/pdal.pc.in
> ++++ b/apps/pdal.pc.in-fixed
> +@@ -1,6 +1,6 @@
> + prefix=@CMAKE_INSTALL_PREFIX@
> + exec_prefix=@CMAKE_INSTALL_PREFIX@/bin
> +-libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@
> ++libdir=@CMAKE_INSTALL_LIBDIR@

Great suggestion, thanks. Tested and it works.
