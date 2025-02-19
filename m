From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack: can't start REPL for missing of `ghc984`
Date: Wed, 19 Feb 2025 22:56:49 +0000
Message-ID: <383344.c2669948036@nixpkgs.nixlore.dev>
In-Reply-To: <383344@nixpkgs.nixlore.dev>
References: <383344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383344#issuecomment-2669948036
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to give stack a nixpkgs channel that contains the compiler you want to use.

https://docs.haskellstack.org/en/stable/topics/nix_integration/

If you google for `nix stack attribute missing ghc` you find a bunch of explanations on how to fix this.
