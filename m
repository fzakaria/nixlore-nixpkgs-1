From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-next] haskell.compiler.*: fix stack overrun in freeHaskellFunPtr on 32bit platforms
Date: Tue, 29 Apr 2025 23:02:53 +0000
Message-ID: <402925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402925
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested that the patch to all GHC versions and tested the issue observed with ghci/isocline with GHC 9.6.7. Doesn't give us pandoc yet which is still blocked on bsb-http-chunked which I'll look into next.

cc @K900 @vcunat

What is the rebuild situation at the moment? Should we restrict this patch to 32bit on -next at least to prevent a huge rebuild?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402925
base-commit: 5b10a3887caf5089bdad6a5d97f955068cf516bc
