From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nix: security updates for 2.24, 2.26, 2.28 and 2.29
Date: Tue, 24 Jun 2025 14:02:18 +0000
Message-ID: <419575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419575
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes for CVE-46415 and CVE-46416

Build have been tested for aarch64-linux, aarch64-darwin, x86_64-linux, x86_64-darwin.
I also tested building release-small.nix for nixpkgs/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/419575
base-commit: 5ec9d2579382597149f853b3983c01a5f915f322
