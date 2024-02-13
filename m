From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.customisation: add makeOverridableGeneric
Date: Tue, 13 Feb 2024 01:26:25 +0000
Message-ID: <288431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288431
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my sketch of a "generic" `lib.makeOverridable` function. It doesn't work yet, but the idea is this could replace functions like `haskell.lib.overrideCabal`, `overridePythonAttrs`, [`overrideRust`](https://github.com/NixOS/nixpkgs/pull/288430), and so on.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/288431
base-commit: 8769e84829f202177373676db04ccd8f645c9ece
