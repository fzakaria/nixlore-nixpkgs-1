From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions: fix on darwin
Date: Fri, 16 May 2025 07:58:48 +0000
Message-ID: <406062.rc2092540920@nixpkgs.nixlore.dev>
In-Reply-To: <406062.rc2090696771@nixpkgs.nixlore.dev>
References: <406062@nixpkgs.nixlore.dev> <406062.rc2090696771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406062#discussion_r2092540920
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/5.4.darwin.patch b/pkgs/development/interpreters/lua-5/5.4.darwin.patch
> @@ -5,15 +5,15 @@
>   TO_BIN= lua luac
>   TO_INC= lua.h luaconf.h lualib.h lauxlib.h lua.hpp
>  -TO_LIB= liblua.a
> -+TO_LIB= liblua.${version}.dylib
> ++TO_LIB= liblua.${pkgversion}.dylib

Got it, thanks!
