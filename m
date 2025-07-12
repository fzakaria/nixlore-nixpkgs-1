From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] degit-rs: drop
Date: Sat, 12 Jul 2025 01:43:48 +0000
Message-ID: <424485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424485
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leaf package was recently added to nixpkgs (#407279). But unfortunately it seems no one noticed that:
* it is unmaintained upstream: no commits for 4 years, and issues have remained unacknowledged for years; and
* it has has vulnerable dependencies (e.g. CVE-2020-25575, GHSA-f67m-9j94-qv9j, CVE-2021-45710).

Because of this, I suggest that this package be removed from nixpkgs.

Cc participants in the May PR that added this package: @chillcicada @drupol @Prince213 @GaetanLepage.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424485
base-commit: 97234ec272c9336ae11e3ff0ce2a6ca25f9e6ca9
