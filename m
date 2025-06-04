From: "SpringerJack" <SpringerJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] megasync: 5.9.0.3 -> 5.12.0.1
Date: Wed, 04 Jun 2025 11:53:36 +0000
Message-ID: <413877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413877
X-GitHub-Login: SpringerJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply updating the version and hash strings does not build due to the unit tests always being built. The added cmake flags are taken from [the AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=megasync).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413877
base-commit: ea34fcd8aeffd688cee989024542e2455a1546a0
