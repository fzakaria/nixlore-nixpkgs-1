From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_fido2-manage:_0-unstable-2024-11-22_=E2=86=92_0-uns?= =?utf-8?q?table-2025-06-06?=
Date: Thu, 26 Jun 2025 11:46:21 +0000
Message-ID: <420213.patch.7c40b26d2096@nixpkgs.nixlore.dev>
In-Reply-To: <420213@nixpkgs.nixlore.dev>
References: <420213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420213/commits/7c40b26d20960d5325a088c3f6b163b808521db2
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-manage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index b6440098e92f..d0a8c2e7de77 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "fido2-manage";
-  version = "0-unstable-2024-11-22";
+  version = "0-unstable-2025-06-06";
 
   src = fetchFromGitHub {
     owner = "token2";
     repo = "fido2-manage";
-    rev = "2c14b222a432e34750bb3929c620bbdffd1c75be";
-    hash = "sha256-xdElYXx+F2XCP5zsbRTmTRyHKGnEt97jNRrQM0Oab5E=";
+    rev = "4fc6a4e0d905dcc2a7bfee70232a0398e9e4b45d";
+    hash = "sha256-olkEUHJ350FIMUlWG37wqSfO2wyYni4CYspwa4lAO5w=";
   };
 
   icon = fetchurl {
