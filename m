From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Fri, 19 Apr 2024 21:40:36 +0000
Message-ID: <305392.c2067315796@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2067315796
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but would you mind adding a comment inside the LHS file and/or the meta description to briefly explain what the script is used for?

Yes, I'll do that.

> still references the the build platform's LLVM

Forgot about that, I'll look into that. This is basically the case the old asserts guarded against?

```
assert targetCC == pkgsHostTarget.targetPackages.stdenv.cc;
assert buildTargetLlvmPackages.llvm == llvmPackages.llvm;
```
