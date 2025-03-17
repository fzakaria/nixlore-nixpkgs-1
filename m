From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 17 Mar 2025 16:07:35 +0000
Message-ID: <390706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, factorize the `root` derivation such that the patched clang version is built separately, and then ROOT is built on top of it. This will be very helpful for ROOT developers, because then it's possible to produce local development builds on top of the `root.clang`.

FYI, @veprbl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/390706
base-commit: bd604e35600d1912e81d6b145e4c62a8507c5aea
