From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ovftool: init at 4.6.2 for x86_64-darwin"
Date: Sat, 20 Apr 2024 19:33:28 +0000
Message-ID: <305609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305609
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#289999

---

This caused `master` to stop evaluating (see e.g. https://gist.github.com/GrahamcOfBorg/dc38895cdb4ce93d6752a77ad212dbb1)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305609
base-commit: 5bfe2b696431927780f3f633a74eb1f0254b55df
