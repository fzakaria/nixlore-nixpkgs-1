From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Fri, 19 Apr 2024 21:20:13 +0000
Message-ID: <305392.c2067297157@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2067297157
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the change to use ghc-settings-edit, but would you mind adding a comment inside the LHS file and/or the meta description to briefly explain what the script is used for?

As mentioned in [this comment of the original PR](https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2037727394), the settings file apparently still references the build platform's LLVM.
Have you had a chance to look into this issue?
I assume it just needs an extra rule to overwrite the LLVM field.

I'll test `pkgsCross.riscv64` and report back in a few days.
