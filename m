From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable haskell-language-server for ghc9101
Date: Fri, 08 Nov 2024 14:59:58 +0000
Message-ID: <345947.c2464974126@nixpkgs.nixlore.dev>
In-Reply-To: <345947@nixpkgs.nixlore.dev>
References: <345947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345947#issuecomment-2464974126
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: I think I figured it out in https://github.com/NixOS/nixpkgs/pull/354537

Hey @maralorn I was sort of expecting for this change to result in `haskell.packages.ghc910.haskell-language-server` to be build by hydra and available in the nixos cache, however [I can see `haskell.packages.ghc98.haskell-language-server`](https://hydra.nixos.org/job/nixpkgs/staging-next/haskell.packages.ghc98.haskell-language-server.x86_64-linux) but https://hydra.nixos.org/job/nixpkgs/staging-next/haskell.packages.ghc910.haskell-language-server.x86_64-linux shows:

> This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.

I don't really understand how all of this work, so suppose I was mistaken, but maybe you can help me figure out how to achieve this? Thanks !
