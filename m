From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] Update pkgs/tools/security/analyzeMFT/default.nix
Date: Wed, 31 Jul 2024 15:40:26 +0000
Message-ID: <331325.patch.24ce6e5687cb@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/24ce6e5687cb2d2954d34058ef54085ff6652a33
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: d-brasher <175485311+d-brasher@users.noreply.github.com>
---
 pkgs/tools/security/analyzeMFT/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
index 077895f65882..f31cfc80e23c 100644
--- a/pkgs/tools/security/analyzeMFT/default.nix
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -16,9 +16,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   meta = {
-    description = ''
-      analyzeMFT.py is designed to fully parse the MFT file from an NTFS filesystem
-      and present the results as accurately as possible in multiple formats.'';
+    description = "Tool to parse the MFT file from an NTFS filesystem";
     homepage = "https://github.com/rowingdude/analyzeMFT";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
