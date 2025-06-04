From: "SpringerJack" <SpringerJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] megasync: 5.9.0.3 -> 5.12.0.1
Date: Wed, 04 Jun 2025 11:56:41 +0000
Message-ID: <413878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413878
X-GitHub-Login: SpringerJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply updating the version and hash strings does not build due to the unit tests always being built. The added cmake flags are taken from [the AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=megasync).

closes #415693

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413878
base-commit: 59779edd7b7d6820067758b7516e7c623af6e58b
