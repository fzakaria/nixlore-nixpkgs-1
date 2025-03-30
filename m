From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages: pull from hackage
Date: Sun, 30 Mar 2025 13:09:58 +0000
Message-ID: <394605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394605
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I did:
- regenerated the package set on latest haskell-updates, got some changes.
- then updated hackage and regenerated again.

What's the usual process on top of this? Some manual checks?

I see that `haskell-language-server` is marked as transitively broken after the pull, which is probably not good. Would this be something to deal with now or later?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394605
base-commit: 878725203fc80308de291d15e27ef945ced831cb
