From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] haskellPackages: update stackage and hackage
Date: Sun, 07 Apr 2024 21:17:27 +0000
Message-ID: <300455.c2041612173@nixpkgs.nixlore.dev>
In-Reply-To: <300455@nixpkgs.nixlore.dev>
References: <300455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300455#issuecomment-2041612173
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently only two relevant appearing build errors on the branch:

- [ ] [[📱❌]](https://hydra.nixos.org/build/254958066) [[🐧❌]](https://hydra.nixos.org/build/254964054) [carp](https://hydra.nixos.org/eval/1805483?filter=carp) @jluttine
- [ ] [[📱❌]](https://hydra.nixos.org/build/254945690) [[🐧❌]](https://hydra.nixos.org/build/254969151) [haskellPackages.eventlog2html](https://hydra.nixos.org/eval/1805483?filter=haskellPackages.eventlog2html) @maralorn

I’ll look into the eventlog thing, not immediately sure what to do about carp.

We also have an eval error on darwin: 
```
in job ‘haskell.compiler.ghc963Binary.x86_64-darwin’:
error: Failed to evaluate ghc-binary-9.6.3: «broken»: is marked as broken
```
What’s going on there?
