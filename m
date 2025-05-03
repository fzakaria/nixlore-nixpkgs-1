From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/rke2: Incorrect message in assertion
Date: Sat, 03 May 2025 03:21:56 +0000
Message-ID: <403803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403803
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/f02fddb8acef29a8b32f10a335d44828d7825b78/nixos/modules/services/cluster/rke2/default.nix#L231

This should read "should NOT be set" rather than "should be set".

I may send a PR soon.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403803
