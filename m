From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Thu, 04 Jul 2024 23:27:50 +0000
Message-ID: <307880.rc1666106218@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1664910748@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1664910748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1666106218
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
> @@ -0,0 +1,1239 @@
> +From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001

tho, as you mentioned on matrix the other day, `rip: <unavailable> ` in the registers is a little disturbing as it should be `0x102c72284`. or at least that is what i expected it to be when i dissembled the thing. would be helpful if we could read the memory at %rcx to see if that maps to what is in %rax and recreate the frame from memory.
