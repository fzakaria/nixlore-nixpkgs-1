From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Thu, 01 Aug 2024 06:52:39 +0000
Message-ID: <278663.rc1699533789@nixpkgs.nixlore.dev>
In-Reply-To: <278663.patch.900e85409e41@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev> <278663.patch.900e85409e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663#discussion_r1699533789
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh b/pkgs/development/tools/misc/c2ffi/c2ffi-wrapper.sh
> @@ -0,0 +1,3 @@
> +#!/bin/sh
> +
> +exec @c2ffi@ $@ -I . -i @libc@/include -i @clang@/resource-root/include $NIX_C2FFI_FLAGS

Does this do anything that `wrapProgram` would not be able to provide?
