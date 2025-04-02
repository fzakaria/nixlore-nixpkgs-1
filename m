From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathgl: 8.0.2 -> 8.0.3
Date: Wed, 02 Apr 2025 12:55:38 +0000
Message-ID: <395474.patch.97da8b0cf41a@nixpkgs.nixlore.dev>
In-Reply-To: <395474@nixpkgs.nixlore.dev>
References: <395474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395474/commits/97da8b0cf41a22bf24d52e1df8d496889d4571b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathgl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mathgl/package.nix b/pkgs/by-name/ma/mathgl/package.nix
index 45095e7f2bf7..6d5f8cee965a 100644
--- a/pkgs/by-name/ma/mathgl/package.nix
+++ b/pkgs/by-name/ma/mathgl/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "mathgl";
-  version = "8.0.2";
+  version = "8.0.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/mathgl/mathgl-${version}.tar.gz";
-    sha256 = "sha256-cWYJlWhKawooI/Z49sQ4q6ukdKEVJGzfX5sLRgq/ysE=";
+    sha256 = "sha256-m7qe5qD4bRuPPzugN008t3b3ctu28aAWhMpsC9ViBNY=";
   };
 
   nativeBuildInputs = [
