From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 15 Jul 2025 16:04:21 +0000
Message-ID: <422342.c3074268008@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3074268008
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure the GHC JS backend is mature enough to remove GHCJS (at least I couldn't get it to work with my old GHCJS project), but I'm not the one maintaining this, so...

There's pretty major output code size regressions, but `nix-build -A haskell.packages.ghcjs.ghc` has been broken for a while anyway. Don't see anyone using ghcjs 8.x getting it from a recent nixpkgs
