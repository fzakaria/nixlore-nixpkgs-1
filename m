From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] haskellPackages: update stackage and hackage
Date: Tue, 30 Jul 2024 12:58:01 +0000
Message-ID: <327219.c2258289983@nixpkgs.nixlore.dev>
In-Reply-To: <327219@nixpkgs.nixlore.dev>
References: <327219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327219#issuecomment-2258289983
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.ghcjs-dom-hello` now also builds on `aarch64-darwin` since the fix for https://github.com/NixOS/nixpkgs/issues/149692 has been merged into `haskell-updates`
