From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: build out of tree on libc++
Date: Tue, 24 Jun 2025 07:41:46 +0000
Message-ID: <419451.c2999183729@nixpkgs.nixlore.dev>
In-Reply-To: <419451@nixpkgs.nixlore.dev>
References: <419451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419451#issuecomment-2999183729
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>     ++ lib.optionals stdenv.cc.isClang [
>       "CFLAGS=-Wno-unused-private-field"
>       "CXXFLAGS=-Wno-unused-private-field"
>     ];
> ```
> 
> without this lines, it is compiling fine for me, should we remove it?

Good catch! Removed.
