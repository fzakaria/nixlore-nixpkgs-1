From: "chadac" <chadac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Sat, 12 Apr 2025 22:47:20 +0000
Message-ID: <398156.c2799066419@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2799066419
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I wasn't sure if it was best... it also looks like this is a very rare occurrence in any other dylibs in `nixpkgs` (I did a large scan of all dylib packages and checked for the same issue, so far only a three haskell libraries has the issue). I'll see if I can get the full scan done.

One thing I have noted is that this occurs before the `install_tool_name` modifications in the `installPhase`.
