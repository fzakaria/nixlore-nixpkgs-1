From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_portaudio:_19.7.0_=E2=86=92_19.7.0-unstable-2?= =?utf-8?q?026-02-19;_portaudiocpp:_init?=
Date: Tue, 17 Feb 2026 22:12:39 +0000
Message-ID: <394989.rc2819326017@nixpkgs.nixlore.dev>
In-Reply-To: <394989.patch.0a35ad640c67@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev> <394989.patch.0a35ad640c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989#discussion_r2819326017
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudiocpp/package.nix b/pkgs/by-name/po/portaudiocpp/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      CMakeLists.txt
> +
> +    # correct installation paths
> +    sed -E -i \
> +      -e 's/^(prefix=).*/\1@CMAKE_INSTALL_PREFIX@/' \
> +      -e 's/^(libdir=).*/\1@CMAKE_INSTALL_FULL_LIBDIR@/' \
> +      -e 's/^(includedir=).*/\1@CMAKE_INSTALL_FULL_INCLUDEDIR@/' \
> +      cmake/portaudiocpp.pc.in

Can we upstream this?
