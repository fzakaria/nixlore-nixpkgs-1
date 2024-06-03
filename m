From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Mon, 03 Jun 2024 23:36:26 +0000
Message-ID: <305392.c2146300935@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2146300935
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] port everything to ghc-settings-edit
- [x] cross splicing for libdw
- [x] cross splicing for gmp
- [x] fix unlit in settings (ref <https://gitlab.haskell.org/ghc/ghc/-/issues/23317>)
- [x] fix LLVM tools in settings

Follow-up PRs:

- [x] #338782
- [ ] rename buildCC, targetCC, installCC
- [x] extend release-cross.nix
- [ ] extend release-haskell.nix
