From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: Add adda as maintainer
Date: Tue, 01 Apr 2025 16:48:32 +0000
Message-ID: <395225.patch.40129eff5669@nixpkgs.nixlore.dev>
In-Reply-To: <395225@nixpkgs.nixlore.dev>
References: <395225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395225/commits/40129eff5669fc53797841aad6f37c966d7aef4a
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-heart/package.nix | 5 ++++-
 pkgs/by-name/an/anytype/package.nix       | 1 +
 pkgs/by-name/ta/tantivy-go/package.nix    | 5 ++++-
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 894390f86e33..6b2f2472a473 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -82,7 +82,10 @@ buildGoModule {
     description = "Shared library for Anytype clients";
     homepage = "https://anytype.io/";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ autrimpo ];
+    maintainers = with lib.maintainers; [
+      autrimpo
+      adda
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index ddfdd44db8b6..21cf65f6c3d0 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -138,6 +138,7 @@ buildNpmPackage {
     maintainers = with lib.maintainers; [
       running-grass
       autrimpo
+      adda
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index 95153c1bb8f0..53cbb9e75085 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -29,6 +29,9 @@ rustPlatform.buildRustPackage rec {
     description = "Tantivy go bindings";
     homepage = "https://github.com/anyproto/tantivy-go";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ autrimpo ];
+    maintainers = with lib.maintainers; [
+      autrimpo
+      adda
+    ];
   };
 }
