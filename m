From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] {ponyc,pony-corral}: add numinit as maintainer
Date: Mon, 18 Nov 2024 05:41:01 +0000
Message-ID: <356875.patch.eb5b77cc3acd@nixpkgs.nixlore.dev>
In-Reply-To: <356875@nixpkgs.nixlore.dev>
References: <356875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356875/commits/eb5b77cc3acdecf069906ac8b0d958531a6f1ece
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit debd6458f7cc134c01b0fe612250068afb5b44f2)
---
 pkgs/development/compilers/ponyc/default.nix     | 1 +
 pkgs/development/compilers/ponyc/pony-corral.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index db3690c7f6d8..dd0d8f8c8e41 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -146,6 +146,7 @@ stdenv.mkDerivation (rec {
       kamilchm
       patternspandemic
       redvers
+      numinit
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/development/compilers/ponyc/pony-corral.nix b/pkgs/development/compilers/ponyc/pony-corral.nix
index 3f52fa1d33d4..87dca22898f1 100644
--- a/pkgs/development/compilers/ponyc/pony-corral.nix
+++ b/pkgs/development/compilers/ponyc/pony-corral.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.ponylang.io";
     changelog = "https://github.com/ponylang/corral/blob/${finalAttrs.version}/CHANGELOG.md";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ redvers ];
+    maintainers = with maintainers; [ redvers numinit ];
     inherit (ponyc.meta) platforms;
   };
 })
