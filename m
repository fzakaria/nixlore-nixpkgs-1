From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Revert "python311Packages.pathlib-abc: 0.1.1 -> 0.2.0"
Date: Thu, 28 Mar 2024 16:17:41 +0000
Message-ID: <299791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299791
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#299290

Regresses pathy, it's only reverse dependency, which in turn blocks spacy, textuals and others.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299791
base-commit: 0da20e2b84cff56eaafadd525027a12788f1c009
