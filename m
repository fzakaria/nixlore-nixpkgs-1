From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Sat, 29 Mar 2025 21:00:51 +0000
Message-ID: <390207.c2764240776@nixpkgs.nixlore.dev>
In-Reply-To: <390207@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#issuecomment-2764240776
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, that didn't work out too well, yet. both darwin builds are failing somewhere in the bootstrap for GHC 9.6. I observed that elsewhere already, is that expected right now?

Not expected, but presumably a new regression on haskell-updates.
