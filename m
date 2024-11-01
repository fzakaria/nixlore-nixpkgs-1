From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pkgsCross.riscv64.gcc14
Date: Fri, 01 Nov 2024 09:40:42 +0000
Message-ID: <351905.c2451598450@nixpkgs.nixlore.dev>
In-Reply-To: <351905@nixpkgs.nixlore.dev>
References: <351905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351905#issuecomment-2451598450
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, ideally cross-building gcc should use the same version of gcc cross-compiler to be able to generate code that target libraries expect. Historically `nixpkgs` was not very diligent about that.

WDYT of the following fix:
- https://github.com/NixOS/nixpkgs/pull/352821
