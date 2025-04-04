From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dub-to-nix: strip git+ prefix from repository URLs
Date: Fri, 04 Apr 2025 05:48:40 +0000
Message-ID: <395937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395937
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, Git dependencies with `git+` prefixed URLs caused build failures due to `fetchgit` receiving invalid URLs (git+https://...)
Fix - Striped `git+` prefix from repository URLs in generated JSON while maintaining validation of the original URL from `dub.selections.json`

Closes #395933
Maintainer: @TomaSajt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395937
base-commit: 6be65cb82fec5dcfb8e3c86e3d2d0caeba115cca
