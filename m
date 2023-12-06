From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix: set enableParallelChecking = false
Date: Wed, 06 Dec 2023 09:02:39 +0000
Message-ID: <272438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272438
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests/gc-auto.sh.test` and others fail nondeterministically.  This is extremely frustrating for doing development on `staging` where every PR has to rebuild `nix`.  This is not worth whatever minor speedup we get from the parallel checks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272438
base-commit: 7180edeb221953f8347d437e487276d59f6badde
