From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager_strongswan: 1.6.0 -> 1.6.1
Date: Fri, 07 Mar 2025 12:44:44 +0000
Message-ID: <387897.patch.d1707a941fef@nixpkgs.nixlore.dev>
In-Reply-To: <387897@nixpkgs.nixlore.dev>
References: <387897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387897/commits/d1707a941fef6023a25930748a91d8de4f8b2600
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager_strongswan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager_strongswan/package.nix b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
index 799c49235410..27ad86a94d45 100644
--- a/pkgs/by-name/ne/networkmanager_strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "NetworkManager-strongswan";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchurl {
     url = "https://download.strongswan.org/NetworkManager/${pname}-${version}.tar.bz2";
-    sha256 = "bbyA9qCboM9hBKMXhJWXgEFN13Fl4pY6zWZXwowlRMI=";
+    sha256 = "sha256-IMb5vOVGvMHeO1h5AJM1gCgSBMluhn1nYA1b8zC4EbY=";
   };
 
   nativeBuildInputs = [
