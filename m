From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gcc: rework, clean up, and document the cursed symlink hack"
Date: Sat, 08 Feb 2025 08:54:34 +0000
Message-ID: <380298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380298
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#378569

Broke some things in weird ways, reverting while I investigate.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380298
base-commit: 1c064f3421bddca1636b76ecce5c6490c0a35c2d
