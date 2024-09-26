From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `llvmPackages.stdenv` should be an actual Clang/LLVM toolchain
Date: Thu, 26 Sep 2024 14:11:37 +0000
Message-ID: <277564.c2377096059@nixpkgs.nixlore.dev>
In-Reply-To: <277564@nixpkgs.nixlore.dev>
References: <277564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277564#issuecomment-2377096059
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I full LLVM stdenv would be very welcome. I'm currently trying to get the Linux build to use some features that require `ld.ldd` and it's pretty messy without a stdenv with ld.lld.
