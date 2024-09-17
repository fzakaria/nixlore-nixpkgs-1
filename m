From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert #342349: "tree-sitter: 0.22.6 -> 0.23.0"
Date: Tue, 17 Sep 2024 14:37:01 +0000
Message-ID: <342558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342558
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d462c989c71e7686e7e89a0252e956cb04c08856.
It's a too big rebuild (~32k total), moving to the staging branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342558
base-commit: 6cda1ddee354c6870f02d70788c7665ef897869a
