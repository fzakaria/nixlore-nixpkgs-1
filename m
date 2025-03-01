From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sat, 01 Mar 2025 21:21:43 +0000
Message-ID: <371032.c2692426049@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2692426049
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.compiler.ghcjs810` now fails:
```
installing package ghc-boot-th
configuring package: ghc-boot-th
/build/configured-ghcjs-src/lib/boot/pkg/ghc-boot-th$ /nix/store/c53w8f6yzcjnsizg631a85s9n55nlifw-cabal-install-3.14.1.1/bin/cabal "v1-configure" "--global" >
Warning: Unknown/unsupported 'ghc' version detected (Cabal 3.14.1.1 supports
'ghc' version < 8.8):
/nix/store/rxr9vsdvcd4aj56wf36wgilsvz94h8mn-ghcjs-8.10.7/bin/ghcjs is based on
GHC version 8.10.7
Warning: No remote package servers have been specified. Usually you would have
one specified in the config file.
Error: [Cabal-7654]
No cabal file found.
Please create a package description file <pkgname>.cabal

fatal: program /nix/store/c53w8f6yzcjnsizg631a85s9n55nlifw-cabal-install-3.14.1.1/bin/cabal returned a nonzero exit code
```
