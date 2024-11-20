From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.14.5-patch1 -> 4.14.9
Date: Wed, 20 Nov 2024 03:26:31 +0000
Message-ID: <357456.patch.d25befdbcf8f@nixpkgs.nixlore.dev>
In-Reply-To: <357456@nixpkgs.nixlore.dev>
References: <357456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357456/commits/d25befdbcf8f8e27c6318b7c966c7105583eea8d
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 31e697a098d4..4357cb4bd97d 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -10,7 +10,7 @@
 , libXxf86vm
 }:
 let
-  version = "4.14.5-patch1";
+  version = "4.14.9";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-NJFv6gdNms+qcouqR/NILnT+l6z0+vOU4bGT6FqaIUw=";
+    hash = "sha256-CmdQ4gEOu9U2e9Wk94uRCRq3OAEuncCAkV+ut4Chy9Q=";
   };
 
   dontUnpack = true;
