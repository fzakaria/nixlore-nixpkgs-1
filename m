From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ceph PyO3 tracking issue
Date: Mon, 10 Feb 2025 06:05:21 +0000
Message-ID: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899358602

---

Ceph uses CPython sub-interpreters in a way that no longer works with newer libraries.

This requires ugly dependency version backport hacks/vendoring in nixpkgs:

https://github.com/NixOS/nixpkgs/blob/6eba2ef25a17bd11bd3aeea237c77e05d8677c94/pkgs/tools/filesystems/ceph/default.nix#L217-L225

This needs to be fixed in upstream Ceph.

We already track tihs in the linked code comments, but this issue tracks it also in an issue so we can have discussion as needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380823
