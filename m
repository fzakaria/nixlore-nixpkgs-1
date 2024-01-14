From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] Update default.nix
Date: Sun, 14 Jan 2024 06:28:15 +0000
Message-ID: <280874.patch.1cabccc2ee16@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/1cabccc2ee16a7260bcd901bd450a1128e3d9e65
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix version and rev
---
 pkgs/data/icons/antu-icon-theme/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
index 2ad626e5e381..37e0eddf5f69 100644
--- a/pkgs/data/icons/antu-icon-theme/default.nix
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -2,17 +2,15 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "antu-icon-theme";
-  version = "ff16444b";
+  version = "0-unstable-2024-01-23";
 
   src = fetchFromGitLab {
     owner = "froodo_alexis";
     repo = "antu-icons";
-    rev = version;
+    rev = "279be277";
     hash = "sha256-CLcr+X/b0moVEBV0O/dzCDq4w5G2+KRLUBdqKm0eAKA=";
   };
 
-  nativeBuildInputs = [ gtk3 ];
-
   dontDropIconThemeCache = true;
 
   installPhase = ''
