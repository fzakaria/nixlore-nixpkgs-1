From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] limine, nixos/limine, nixosTests.limine: inherit pkgs.limine maintainers, add johnrtitor
Date: Fri, 23 May 2025 09:37:20 +0000
Message-ID: <410094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410094
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense that limine maintainers would also maintain its modules and tests. So instead of fragmenting maintainer entries, just reuse.

In addition, add myself to limine maintainers list. I have recently taken an interest to limine after secureBoot support (it just seems superior to systemd-boot). I am willing to review and merge Limine PRs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/410094
base-commit: 4fedf57b147a717f7e3c9c1a165cd8c2cba16ff8
