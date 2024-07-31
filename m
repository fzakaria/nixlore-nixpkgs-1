From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] Update pkgs/tools/security/analyzeMFT/default.nix
Date: Wed, 31 Jul 2024 15:40:24 +0000
Message-ID: <331325.patch.0832f9708088@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/0832f9708088451bc0129c7d25c20b48fbe06410
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: d-brasher <175485311+d-brasher@users.noreply.github.com>
---
 pkgs/tools/security/analyzeMFT/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
index 1b45d7ce25df..fadeff98bb42 100644
--- a/pkgs/tools/security/analyzeMFT/default.nix
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "analyzeMFT";
-  version = "4.0.0";
+  version = "4.0";
 
   src = fetchFromGitHub {
     owner = "rowingdude";
     repo = "analyzeMFT";
-    rev = "b6ed04faaf0210708fde75488d4399a1a6bd4822";
-    hash = "sha256-DeEHGlP0o9zSCPA4bERVpkgesPIF9Ln2ET8cVmYk3HY=";
+    rev = "v${version}";
+    hash = "sha256-uZxNW/+BPEZRp/XOlBoDCI4KozQ0svS3OSrR73GmDTg=";
   };
 
   meta = with lib; {
