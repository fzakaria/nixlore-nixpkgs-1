From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CoinMP: mark broken for darwin
Date: Sun, 21 Jan 2024 14:52:20 +0000
Message-ID: <282609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282609
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoinMP: mark broken for darwin

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282606

log failures:

  - aarch64-darwin: https://hydra.nixos.org/build/246540922/nixlog/1
  - x86_64-darwin: https://hydra.nixos.org/build/246525811/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282609
base-commit: 7da66b359bcffc532b67035b54b49c25b0c0480c
