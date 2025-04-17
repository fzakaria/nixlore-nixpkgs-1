From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Thu, 17 Apr 2025 12:12:43 +0000
Message-ID: <381219.c2812670985@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#issuecomment-2812670985
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is pandoc now mandatory? Because this breaks support for riscv64.
> 
> elaborate?

We don't have bootstrap binaries for riscv64 for ghc (haskell compiler). Pandoc is written in haskell.
