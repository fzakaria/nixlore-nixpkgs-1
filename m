From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.ghc910: overrides for cabal-install and haskell-language-server.
Date: Fri, 23 Aug 2024 10:58:57 +0000
Message-ID: <336630.c2306843252@nixpkgs.nixlore.dev>
In-Reply-To: <336630@nixpkgs.nixlore.dev>
References: <336630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336630#issuecomment-2306843252
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

really cool, kinda sad that we duplicated so much work but oh well.
apply-refact is only needed for the hlint plugin, which according to https://haskell-language-server.readthedocs.io/en/stable/support/plugin-support.html is not compilable, i have a devShell which builds HLS [here](https://github.com/eldritch-cookie/network-quick-bread/blob/master/flake.nix). 
By default HLS won't compile with ghc-exactprint 1.10.0.0 i don't remember if jailbreaking works but using 1.9.0.0 definitely does. i was unable to get either the stylish-haskell or the retrie plugin to compile. hope this helped
