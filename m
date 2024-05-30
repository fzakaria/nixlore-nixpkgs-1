From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nix: 2.18 -> 2.22"
Date: Thu, 30 May 2024 11:03:56 +0000
Message-ID: <315858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315858
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#315262 cc @Mic92 @lovesegfault 

Looking into fixing the test failure https://hydra.nixos.org/build/261759976/nixlog/18 here

https://github.com/NixOS/nixpkgs/blob/d8a5a620da8e1cae5348ede15cd244705e02598c/nixos/tests/misc.nix#L75-L86

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315858
base-commit: d8a5a620da8e1cae5348ede15cd244705e02598c
