From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: `allowUnreproducibleOptimizations` nixpkgs config option
Date: Fri, 26 Jul 2024 09:17:40 +0000
Message-ID: <330124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330124
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Rationale

Bit-for-bit reproduciblity is a sensible default, especially considering that nix uses a binary cache by default. However, some users would prefer to either get additional performance (python, for example, gains 10-15% real-world-performance faster with PGO, and up to 40% better scores in synthetic benchmarks) or better battery life (such as with my case).

## Proposed Solution

A nixpkgs config option, `allowUnreproducibleOptimizations`, which can be used by derivations as the default value for parameters like:

https://github.com/NixOS/nixpkgs/blob/da8fd5be9f9ae454e56fe8ef69931cff19f30920/pkgs/development/interpreters/python/cpython/default.nix#L67

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330124
