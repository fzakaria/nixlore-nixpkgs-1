From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-gtktheme: 0-unstable-2022-07-17 -> 0-unstable-2025-02-11
Date: Sun, 23 Feb 2025 12:23:46 +0000
Message-ID: <384504.patch.b3b944c86182@nixpkgs.nixlore.dev>
In-Reply-To: <384504@nixpkgs.nixlore.dev>
References: <384504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384504/commits/b3b944c861824e761fb07cbcc524c69621ccbdd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-gtktheme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-gtktheme/package.nix b/pkgs/by-name/la/labwc-gtktheme/package.nix
index 7dfdffd33a9e..629db2c391fa 100644
--- a/pkgs/by-name/la/labwc-gtktheme/package.nix
+++ b/pkgs/by-name/la/labwc-gtktheme/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "labwc-gtktheme";
-  version = "0-unstable-2022-07-17";
+  version = "0-unstable-2025-02-11";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-gtktheme";
-    rev = "0eb103701775ecd3aa4d517f42dede4f56381241";
-    hash = "sha256-aeF6unzR9bqaKXkqOHlGrMdPx3xXCtig58tKVliUO4g=";
+    rev = "619fa316702a6c21a0d974d7cf3dde0b82f9f64b";
+    hash = "sha256-mhpN8H42dJwc+3os3I48mmAWQJQCrO4yjbuMPTmHbsI=";
   };
 
   nativeBuildInputs = [
