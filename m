From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] proton-ge-bin: remove uneeded changes
Date: Wed, 05 Feb 2025 01:50:34 +0000
Message-ID: <379467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379467
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package modifies some of the files so that steam automatically switches when the package is updated. However, from my testing, it seems the proton script doesn't need to be patched. The name that was being changed in that file is only used by the script when updating the prefix.

maintainers: @NotAShelf @Shawn8901

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379467
base-commit: 41b9d91a495f4714a7b54c7bc838b951f09203a8
