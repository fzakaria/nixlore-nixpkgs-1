From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.34.0 -> 3.34.2
Date: Fri, 11 Dec 2026 19:59:51 +0000
Message-ID: <600990.patch.36f2fb6cade4@nixpkgs.nixlore.dev>
In-Reply-To: <600990@nixpkgs.nixlore.dev>
References: <600990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600990/commits/36f2fb6cade407a82907c829e62552abc9b542d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index aecd3c844770..840ea1a3ae03 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -72,13 +72,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.34.0";
+  version = "3.34.2";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-uTni9ds9Uom0mA8/uyTHMOtjxTtc8AH24fxQPrKCj6Y=";
+    hash = "sha256-Jf3oKW0cfC4uV1PV/AYKan0kD3n1w55vqQvHE5gk9jE=";
   };
 
   postPatch = ''
