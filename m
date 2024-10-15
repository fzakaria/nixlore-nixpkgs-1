From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Tue, 15 Oct 2024 01:12:47 +0000
Message-ID: <305146.c2412620856@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2412620856
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it was actually @angerman [who said this](https://matrix.to/#/!RbXGJhHMsnQcNIDFWN:nixos.org/$V9uY_uPLcCKfpgA2fl3TXkVQJEFjjoItryHnL4E4WHY?via=nixos.org&via=matrix.org&via=tchncs.de):

> It’s the same for ghc. It emits llvm textual IR. As long as llvm doesn’t change the textual IR format or semantics, it’s the same. In fact GHC hasn’t changed its llvm codegen and just opened up the upper llvm boundary over the last few compiler versions.
