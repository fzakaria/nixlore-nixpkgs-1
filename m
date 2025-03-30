From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager_strongswan: 1.6.1 -> 1.6.2
Date: Sun, 30 Mar 2025 01:47:32 +0000
Message-ID: <394501.patch.31b8468afb6f@nixpkgs.nixlore.dev>
In-Reply-To: <394501@nixpkgs.nixlore.dev>
References: <394501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394501/commits/31b8468afb6f312aa221a5f05aba7cc4bbd604e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager_strongswan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager_strongswan/package.nix b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
index 27ad86a94d45..1f19a10087c1 100644
--- a/pkgs/by-name/ne/networkmanager_strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "NetworkManager-strongswan";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchurl {
     url = "https://download.strongswan.org/NetworkManager/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-IMb5vOVGvMHeO1h5AJM1gCgSBMluhn1nYA1b8zC4EbY=";
+    sha256 = "sha256-jL8kf63MsCbTTvYn1M7YbpUOMXPl2h/ZY7Rpz2rAr34=";
   };
 
   nativeBuildInputs = [
