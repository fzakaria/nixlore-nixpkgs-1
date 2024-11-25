From: "Srylax" <71783705+Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fido2-manage: 0-unstable-2024-09-24 -> 0-unstable-2024-11-22
Date: Mon, 25 Nov 2024 12:31:32 +0000
Message-ID: <358980.patch.ce9f5acf5ea5@nixpkgs.nixlore.dev>
In-Reply-To: <358980@nixpkgs.nixlore.dev>
References: <358980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358980/commits/ce9f5acf5ea5f1c88d21462e2a9e2df0ae3380f1
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-manage/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 08cfd6a6e0d5..633a148451e4 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "fido2-manage";
-  version = "0-unstable-2024-09-24";
+  version = "0-unstable-2024-11-22";
 
   src = fetchFromGitHub {
     owner = "token2";
     repo = "fido2-manage";
-    rev = "6aef9ceccdf7bcc60a9298e51a4db633256925df";
-    hash = "sha256-rXTL6wpdvCifakmxH14wBLbhTptNYNFGEPskpUy3IjA=";
+    rev = "2c14b222a432e34750bb3929c620bbdffd1c75be";
+    hash = "sha256-xdElYXx+F2XCP5zsbRTmTRyHKGnEt97jNRrQM0Oab5E=";
   };
 
   icon = fetchurl {
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     '';
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       desktopName = "Fido2 Manager";
       name = "fido2-manage";
       exec = "fido2-manage-gui";
