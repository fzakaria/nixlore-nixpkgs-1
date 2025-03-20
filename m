From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multiviewer-for-f1: 1.38.1 -> 1.42.1
Date: Thu, 20 Mar 2025 22:49:49 +0000
Message-ID: <391691.patch.6c4149bfcde5@nixpkgs.nixlore.dev>
In-Reply-To: <391691@nixpkgs.nixlore.dev>
References: <391691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391691/commits/6c4149bfcde57af0054745801fe61af2368b5906
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index e77069a76c54..aa53af3130d1 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -24,15 +24,15 @@
   xorg,
 }:
 let
-  id = "203624820";
+  id = "237882044";
 in
 stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
-  version = "1.36.2";
+  version = "1.42.1";
 
   src = fetchurl {
     url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-b9Sx5Zcn+zQ9yFwrosHp1bTENByhBUU3VJfZA2HPoPU=";
+    sha256 = "sha256-ij3i073j9JKGGVMZ8mLSIEimhUw0RNFfTqqlLAK31OE=";
   };
 
   nativeBuildInputs = [
