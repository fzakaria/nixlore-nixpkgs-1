From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tboot: 1.11.3 -> 1.11.7
Date: Sun, 16 Mar 2025 06:14:48 +0000
Message-ID: <390304.patch.b4a7d4112c22@nixpkgs.nixlore.dev>
In-Reply-To: <390304@nixpkgs.nixlore.dev>
References: <390304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390304/commits/b4a7d4112c228aa9cb0c39c026938998615498f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tboot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tb/tboot/package.nix b/pkgs/by-name/tb/tboot/package.nix
index f26ab8c154a0..d0f39e5c2b24 100644
--- a/pkgs/by-name/tb/tboot/package.nix
+++ b/pkgs/by-name/tb/tboot/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tboot";
-  version = "1.11.3";
+  version = "1.11.7";
 
   src = fetchurl {
     url = "mirror://sourceforge/tboot/${pname}-${version}.tar.gz";
-    hash = "sha256-TIs/xLxLBkKBN0a0CRB2KMmCq8QgICH1++i485WDU3A=";
+    hash = "sha256-D8GE70yQh40YPnGcahHncyBHHh1MD+GmECATJVOtKnI=";
   };
 
   buildInputs = [
