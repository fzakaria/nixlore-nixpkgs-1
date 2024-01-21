From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv on riscv64-linux: bootstrap-tools needs updating
Date: Sun, 21 Jan 2024 07:56:02 +0000
Message-ID: <275848.c1902546075@nixpkgs.nixlore.dev>
In-Reply-To: <275848@nixpkgs.nixlore.dev>
References: <275848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275848#issuecomment-1902546075
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (this is a copy of [the message I sent on #stdenv:nixos.org](https://matrix.to/#/%23stdenv%3Anixos.org/%24z7I1Wl4iI_ZRCEVy_PnOWeF0I9S8w9pPTw_21ZHjHd4?via=matrix.org&via=kde.org&via=matrix.mit.edu&via=nixos.dev))
> 
> `stdenv` is currently broken for riscv64-linux in staging due to the 5-year-old assembler in the bootstrap tarball not supporting the vector extension. I built a new one (`freshBootstrapTools.build` on [5a09cb4](https://github.com/NixOS/nixpkgs/commit/5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8)) and verified that it fixes the issue.
> 
> @lovesegfault I [was told](https://matrix.to/#/%23riscv%3Anixos.org/%24ViH1-25_TiLNUaxXaeppFoYhA4xvaCbIfTl6CRaTtzM?via=nixos.org&via=matrix.org&via=nixos.dev) by @RaitoBezarius to ping you for upload on tarballs.nixos.org
> 
> Related: #253713

Also it seems that link to commit currently points somewhere else, could you fix it?
