From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on LLVM stdenv
Date: Sun, 16 Jun 2024 15:04:53 +0000
Message-ID: <311930.c2171733469@nixpkgs.nixlore.dev>
In-Reply-To: <311930@nixpkgs.nixlore.dev>
References: <311930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311930#issuecomment-2171733469
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just curious, what's the difference between libgcc and libgcc_s?
I asked the same question and came across these non-authoritative sources:
https://unix.stackexchange.com/questions/1812/what-does-libgcc-s-so-contain#comment351740_1812
https://stackoverflow.com/questions/4547384/difference-between-lgcc-s-and-gcc

My current impression is that rust itself is inserting a `-lgcc_s` because it thinks it is needed here.
