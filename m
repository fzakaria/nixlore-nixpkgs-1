From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 19:27:10 +0000
Message-ID: <307880.rc1667417630@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667399789@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667399789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667417630
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/gen_compile_stubs.py b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env python

> yeah, i was thinking if it reduces the number of times python needs to be built in the bootstrap. if it is already built it doesn't really matter.

Python is built only three times (minimal once, full twice). Ideally, Python would be built only twice (minimal once and fully once), but eliminating the extra Pythons is difficult.
