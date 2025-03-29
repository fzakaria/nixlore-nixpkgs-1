From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Sat, 29 Mar 2025 12:23:51 +0000
Message-ID: <390207.c2763341064@nixpkgs.nixlore.dev>
In-Reply-To: <390207@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#issuecomment-2763341064
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have kicked off builds for haskell `hello` on {aarch64,x86_64}-{darwin,linux} earlier, but feel free to merge if you already built or feel confident about it.

Hm, that didn't work out too well, yet. both darwin builds are failing somewhere in the bootstrap for GHC 9.6. I observed that elsewhere already, is that expected right now?

(given that the hydra jobset for haskell-packages only builds x86_64-linux nowadays, it's not surprising, I guess)

Edit: The linux-builds were fine.
