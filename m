From: "Chatnoir Miki" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlitestudio: 3.4.5 -> 3.4.6
Date: Thu, 28 Nov 2024 03:27:37 +0000
Message-ID: <359730.patch.053ae2cfff10@nixpkgs.nixlore.dev>
In-Reply-To: <359730@nixpkgs.nixlore.dev>
References: <359730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359730/commits/053ae2cfff10077edf6f1223b445c3115fdaff6b
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitestudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
index 2e9a3af2e42b..c8d231c2538a 100644
--- a/pkgs/by-name/sq/sqlitestudio/package.nix
+++ b/pkgs/by-name/sq/sqlitestudio/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "sqlitestudio";
-  version = "3.4.5";
+  version = "3.4.6";
 
   src = fetchFromGitHub {
     owner = "pawelsalawa";
     repo = "sqlitestudio";
     rev = version;
-    hash = "sha256-51gvjQULHI4MC+odsLPjK2n/9dIMrhq8S9R/uMGueXU=";
+    hash = "sha256-ETahZYAbayQEo+1mlSlJkUgzskIgdDdDM/MMOL2kXMk=";
   };
 
   nativeBuildInputs =
