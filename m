From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "haskell.compiler.ghc98: 9.8.3 -> 9.8.2"
Date: Tue, 19 Nov 2024 19:55:47 +0000
Message-ID: <354789.c2486624073@nixpkgs.nixlore.dev>
In-Reply-To: <354789@nixpkgs.nixlore.dev>
References: <354789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354789#issuecomment-2486624073
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will have to wait until we can test the haskell package sets on Hydra again. The release of 24.11 is the priority at the moment, so this may take some time. Nothing really hinges on this PR in particular, you can use `ghc983` regardless of whether it is the default `ghc98` or not. The HLS fixes are waiting to be built as well, though.
