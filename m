From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] Update pkgs/tools/security/analyzeMFT/default.nix
Date: Wed, 31 Jul 2024 15:40:25 +0000
Message-ID: <331325.patch.408614fcef6f@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/408614fcef6fd9710dfcfa2feaf579eecf858550
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: d-brasher <175485311+d-brasher@users.noreply.github.com>
---
 pkgs/tools/security/analyzeMFT/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
index fadeff98bb42..077895f65882 100644
--- a/pkgs/tools/security/analyzeMFT/default.nix
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -15,14 +15,14 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-uZxNW/+BPEZRp/XOlBoDCI4KozQ0svS3OSrR73GmDTg=";
   };
 
-  meta = with lib; {
+  meta = {
     description = ''
       analyzeMFT.py is designed to fully parse the MFT file from an NTFS filesystem
       and present the results as accurately as possible in multiple formats.'';
     homepage = "https://github.com/rowingdude/analyzeMFT";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ MikeHorn-git ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ MikeHorn-git ];
     mainProgram = "analyzeMFT";
   };
 }
