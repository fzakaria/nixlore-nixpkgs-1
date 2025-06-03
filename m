From: "amigalemming" <amigalemming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cvc5: add flags for additional feature and dependencies
Date: Tue, 03 Jun 2025 08:52:50 +0000
Message-ID: <413530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413530
X-GitHub-Login: amigalemming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shadaj 
I want to use CVC5 with Haskell/SBV. Unfortunately, when called from SBV, CVC5 complains about missing Libpoly support and suggests that I compile it with configure option `--poly`. How about adding Nix package flags for such additional features?

In a related ticket you can see how CVC5 complains about missing Libpoly support:
https://github.com/NixOS/nixpkgs/issues/282532

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413530
