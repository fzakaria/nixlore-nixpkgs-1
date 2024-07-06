From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 19:16:56 +0000
Message-ID: <307880.rc1667414659@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667399789@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667399789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667414659
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/gen_compile_stubs.py b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env python

If this is bikeshedded at all, it should probably stay Python so it can spit out a more efficiently‐compiling string literal rather than a bunch of integer literal nodes, as I discussed on Matrix. (Although maybe there’s a nice way to C‐escape a byte string in shell, I dunno. I’d rather see a Python script than a Bash one any day, personally.)
