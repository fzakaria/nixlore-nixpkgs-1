From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-github: add nix to dependencies
Date: Thu, 27 Mar 2025 17:14:41 +0000
Message-ID: <393781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393781
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-prefetch-github` breaks when `nix-prefetch-git`/`nix-prefetch-url` aren't in the user's PATH.
To fix this, I added `nix` to `propagatedBuildInputs` to ensure these tools are available in the runtime environment.

Closes #393703
Maintainers: @seppeljordan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/393781
base-commit: b09b796d1f6a53d17c68460c8dab42970a207683
