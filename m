From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: fetch brokenPlugins from Wayback Machine
Date: Mon, 24 Feb 2025 03:27:32 +0000
Message-ID: <384668.patch.bb57c7704e59@nixpkgs.nixlore.dev>
In-Reply-To: <384668@nixpkgs.nixlore.dev>
References: <384668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384668/commits/bb57c7704e59c0945dd9085eea70bca67bb4a95b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/readme.md              | 2 +-
 .../editors/jetbrains/source/brokenPlugins.json            | 1 -
 pkgs/applications/editors/jetbrains/source/build.nix       | 7 ++++++-
 3 files changed, 7 insertions(+), 3 deletions(-)
 delete mode 100644 pkgs/applications/editors/jetbrains/source/brokenPlugins.json

[nixlore: this patch is 2704250 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
diff --git a/pkgs/applications/editors/jetbrains/source/brokenPlugins.json b/pkgs/applications/editors/jetbrains/source/brokenPlugins.json
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bb57c7704e59c0945dd9085eea70bca67bb4a95b.patch
