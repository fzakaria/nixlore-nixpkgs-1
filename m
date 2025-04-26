From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxquota: 4.09 -> 4.10
Date: Sat, 26 Apr 2025 00:46:15 +0000
Message-ID: <401921.patch.118521021bc6@nixpkgs.nixlore.dev>
In-Reply-To: <401921@nixpkgs.nixlore.dev>
References: <401921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401921/commits/118521021bc60697182b8531c7a1747bd11f6909
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxquota/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linuxquota/package.nix b/pkgs/by-name/li/linuxquota/package.nix
index 8543256ec87e..04e5d71dbe9c 100644
--- a/pkgs/by-name/li/linuxquota/package.nix
+++ b/pkgs/by-name/li/linuxquota/package.nix
@@ -10,12 +10,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "4.09";
+  version = "4.10";
   pname = "quota";
 
   src = fetchurl {
     url = "mirror://sourceforge/linuxquota/quota-${version}.tar.gz";
-    sha256 = "sha256-nNrKFUvJKvwxF/Dl9bMgjdX4RYOvHPBhw5uqCiuxQvk=";
+    sha256 = "sha256-oEoMr8opwVvotqxmDgYYi8y4AsGe/i58Ge1/PWZ+z14=";
   };
 
   outputs = [
