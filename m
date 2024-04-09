From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.ghcjs.buildPackages.haskell.compiler.ghc{98,HEAD}
Date: Tue, 09 Apr 2024 20:21:33 +0000
Message-ID: <286397.c2045986851@nixpkgs.nixlore.dev>
In-Reply-To: <286397@nixpkgs.nixlore.dev>
References: <286397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286397#issuecomment-2045986851
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#302887 fixes the cache problems with the newer emcsripten. We'll have to wait for #302552 which fixes an unrelated problem in LLVM for ghcjs.
