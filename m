From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.itg3encore: 0-unstable-2026-11-30 -> 0-unstable-2026-12-03
Date: Sat, 12 Dec 2026 14:07:12 +0000
Message-ID: <601365.patch.6eba10098c21@nixpkgs.nixlore.dev>
In-Reply-To: <601365@nixpkgs.nixlore.dev>
References: <601365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601365/commits/6eba10098c21a0df42960aa30e82015da129668b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/itg3encore.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/itg3encore.nix b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
index 1f9c97d92d69..5043dc7411da 100644
--- a/pkgs/by-name/it/itgmania/themes/itg3encore.nix
+++ b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "itg3encore";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "DarkBahamut162";
     repo = "itg3encore";
-    rev = "02d545281d42b4f319920856e04bcb37955b53da";
-    hash = "sha256-ghk3kAv/O7KmXd1SAezd2ro8/HhbXR2r9aoH2Axc9bY=";
+    rev = "33fa0a7e9211cece3f8e753efd86f634ead0d1c6";
+    hash = "sha256-3HPaiw5hSdPH9i/aFMZE+KS2H+1LgYgH+xULUwH86NQ=";
   };
 
   postInstall = ''
