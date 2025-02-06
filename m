From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-backup-extractor: update to latest version
Date: Thu, 06 Feb 2025 15:04:51 +0000
Message-ID: <379853.patch.96fec868052a@nixpkgs.nixlore.dev>
In-Reply-To: <379853@nixpkgs.nixlore.dev>
References: <379853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379853/commits/96fec868052a5d184263c8a9c0e680ecb8c0ed8e
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-backup-extractor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/android-backup-extractor/package.nix b/pkgs/by-name/an/android-backup-extractor/package.nix
index 61d8f55ea538..99cb71e60bd0 100644
--- a/pkgs/by-name/an/android-backup-extractor/package.nix
+++ b/pkgs/by-name/an/android-backup-extractor/package.nix
@@ -6,13 +6,13 @@
   jre,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "android-backup-extractor";
-  version = "20210909062443-4c55371";
+  version = "0-unstable-2025-01-15-62310d4";
 
   src = fetchurl {
-    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/${version}/abe.jar";
-    sha256 = "0ms241kb4h9y9apr637sb4kw5mml40c1ac0q4jcxhnwr3dr05w1q";
+    url = "https://github.com/nelenkov/android-backup-extractor/releases/download/latest/abe-62310d4.jar";
+    hash = "sha256-KY85I8OJCH7z6U6y9UbelFb3rvBVCid+AjJcucNGLdA=";
   };
 
   dontUnpack = true;
