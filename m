From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musikcube: 3.0.3 -> 3.0.4
Date: Tue, 16 Jul 2024 06:39:50 +0000
Message-ID: <327573.patch.e053dd43a84c@nixpkgs.nixlore.dev>
In-Reply-To: <327573@nixpkgs.nixlore.dev>
References: <327573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327573/commits/e053dd43a84c9f7562185903bb59b04f6b5957c2
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musikcube/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/musikcube/package.nix b/pkgs/by-name/mu/musikcube/package.nix
index af318e978122..8eb5536f39ba 100644
--- a/pkgs/by-name/mu/musikcube/package.nix
+++ b/pkgs/by-name/mu/musikcube/package.nix
@@ -3,7 +3,7 @@
   cmake,
   curl,
   fetchFromGitHub,
-  ffmpeg_7-headless,
+  ffmpeg-headless,
   gnutls,
   lame,
   lib,
@@ -32,17 +32,17 @@
 }:
 
 let
-  ffmpeg = ffmpeg_7-headless;
+  ffmpeg = ffmpeg-headless;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "musikcube";
-  version = "3.0.3";
+  version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "clangen";
     repo = "musikcube";
     rev = finalAttrs.version;
-    hash = "sha512-Yqh35hyGzGZlh4UoHK0MGYBa+zugYJg3F+8F223saTdDChiX4cSncroSTexRyJVGm7EE8INNJoXg3HU6bZ08lA==";
+    hash = "sha512-ibpSrzbn2yGNgWnjAh4sG9ZRFImxjE2sq6tu9k0w1QAAr/OWSTwtaIuK71ClT6yt4HKyRk1KSaXa+/IzOHI6Kg==";
   };
 
   outputs = [
