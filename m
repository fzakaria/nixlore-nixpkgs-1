From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install should support --print-build-logs and --keep-results
Date: Tue, 30 Jan 2024 19:32:33 +0000
Message-ID: <285062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285062
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix build has --print-build-logs and --keep-results. which means on a failing build that nix log /path/to/derivation would work with nixos-install.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285062
