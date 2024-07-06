From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 19:32:26 +0000
Message-ID: <307880.rc1667418288@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667399789@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667399789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667418288
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/gen_compile_stubs.py b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env python

Also note that I’m probably not going to change it to produce the string literal because the script isn’t big enough that it really matters for compile performance. Eventually, it might be nice to switch to C23 `#embed`, but that just landed a few weeks ago in clang. It probably won’t be available for Darwin to use until next year’s clang 20 bump.
