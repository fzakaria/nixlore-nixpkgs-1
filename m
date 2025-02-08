From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo-lts: 7.0.12 -> 7.0.13
Date: Sat, 08 Feb 2025 21:18:11 +0000
Message-ID: <380461.patch.ae0c5ed53ef0@nixpkgs.nixlore.dev>
In-Reply-To: <380461@nixpkgs.nixlore.dev>
References: <380461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380461/commits/ae0c5ed53ef030858d7a2c21b152288a59664897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a security release.

https://codeberg.org/forgejo/forgejo/releases/tag/v7.0.13

https://codeberg.org/forgejo/forgejo/src/commit/97f743a89e6e918f66d6297d298d0a44a21aceaa/release-notes-published/7.0.13.md

diff: https://codeberg.org/forgejo/forgejo/compare/v7.0.12...v7.0.13
(cherry picked from commit b757a40d91f6f877891fa3b75117bf86d15d4562)
---
 pkgs/by-name/fo/forgejo/lts.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 3b7a8f5e7095..f7850c6ef40f 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "7.0.12";
-  hash = "sha256-8rX/w4EqZwbs1xaHEkwN02+PQQD7e9VAXVrCqYwm3o0=";
-  npmDepsHash = "sha256-suPR7qcxXuK8AJfk47EcQRWtSo5V3jad4Ci122lbBR0=";
-  vendorHash = "sha256-seC8HzndQ10LecU+ii3kCO3ZZeCc3lqAujWbMKwNbpI=";
+  version = "7.0.13";
+  hash = "sha256-mqpqxr5HE0CoDZkTIdZQEcWFywVw4HVwvPfrdXKp8tk=";
+  npmDepsHash = "sha256-R78/L6HS8pUNccrctBJ2E8ndS/RBHd+mTvl0JPoxr8Q=";
+  vendorHash = "sha256-FyFmuJQqe+MUjhXEoB5VlSmTLSsCVbigz4H3jaQhKrE=";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex"
