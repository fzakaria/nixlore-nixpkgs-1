From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nibtools: 0-unstable-2024-02-22 -> 0-unstable-2024-11-30
Date: Sun, 23 Mar 2025 15:17:17 +0000
Message-ID: <392410.patch.a33c1d408b0d@nixpkgs.nixlore.dev>
In-Reply-To: <392410@nixpkgs.nixlore.dev>
References: <392410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392410/commits/a33c1d408b0d3944f57da9d97ac34e2f9d5eaa1b
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nibtools/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nibtools/package.nix b/pkgs/by-name/ni/nibtools/package.nix
index 84b80b412a79..9671ba282b7a 100644
--- a/pkgs/by-name/ni/nibtools/package.nix
+++ b/pkgs/by-name/ni/nibtools/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "nibtools";
-  version = "0-unstable-2024-02-22";
+  version = "0-unstable-2024-11-30";
 
   src = fetchFromGitHub {
     owner = "OpenCBM";
     repo = "nibtools";
-    rev = "1d69f64eec55031c346a2ce115227479f9579a8a";
-    hash = "sha256-+hnkj0uevURkRboTH8WbSt82pZTdWL4ii2PKr6NO0Cg=";
+    rev = "91344e0ee357780a90ad7fe3a0a0721a2e11f265";
+    hash = "sha256-0skAavJe01b+4Z7LEfS2qIhqkwj8XhOwmflhYPEynw4=";
   };
 
   NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
@@ -41,11 +41,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "disk transfer utility for imaging and converting commodore 64 disk images";
     homepage = "https://github.com/OpenCBM/nibtools/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ matthewcroughan ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    platforms = lib.platforms.all;
   };
 }
