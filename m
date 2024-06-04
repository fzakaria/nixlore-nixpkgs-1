From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: ghc-options are lost when cross-compiling (including pkgsStatic)
Date: Tue, 04 Jun 2024 12:26:26 +0000
Message-ID: <286285.c2147409236@nixpkgs.nixlore.dev>
In-Reply-To: <286285@nixpkgs.nixlore.dev>
References: <286285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286285#issuecomment-2147409236
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to reproduce this with plain cabal in https://github.com/haskell/cabal/issues/10069.
