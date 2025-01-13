From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysolfc: 3.1.0 -> 3.2.0
Date: Mon, 13 Jan 2025 03:15:08 +0000
Message-ID: <373353.patch.c0e8ae259169@nixpkgs.nixlore.dev>
In-Reply-To: <373353@nixpkgs.nixlore.dev>
References: <373353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373353/commits/c0e8ae2591696c2a5fbf8fc0ff9cfed4797fbe4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pysolfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
index dede95fe0c80..24db01ddaecf 100644
--- a/pkgs/games/pysolfc/default.nix
+++ b/pkgs/games/pysolfc/default.nix
@@ -12,11 +12,11 @@
 
 python311Packages.buildPythonApplication rec {
   pname = "pysolfc";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchzip {
     url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
-    hash = "sha256-rz4m5KZyxMwi6e9qYDgLG7ANWmVb/Xpp2tljCax+3z8=";
+    hash = "sha256-0Thvg9sNNXkF0GJ03A4qt3yobezVtBsGT4U4Nd44Ftg=";
   };
 
   cardsets = stdenv.mkDerivation rec {
