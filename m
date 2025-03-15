From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Sat, 15 Mar 2025 16:17:37 +0000
Message-ID: <348786.c2726763670@nixpkgs.nixlore.dev>
In-Reply-To: <348786@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#issuecomment-2726763670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [This PR](https://github.com/python/cpython/pull/130906) probably fixes our problem and it almost reaches the final stage.

Picked and confirmed it builds on x86_64-linux and aarch64-darwin for `python314FreeThreading`. Python 3.13.2 still pins to llvm 18, and I think we may just want to skip it.

Unfortunately I had no luck confirming that the JIT actually works.
