From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.aiowebdav2: 1.0.3 -> 1.0.4
Date: Fri, 11 Dec 2026 15:52:16 +0000
Message-ID: <600860.patch.63d57886b373@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/63d57886b373349d194513e090b7b64395798d85
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aiowebdav2/compare/v1.0.3...v1.0.4

Changelog: https://github.com/jpbede/aiowebdav2/releases/tag/v1.0.4
---
 pkgs/development/python-modules/aiowebdav2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebdav2/default.nix b/pkgs/development/python-modules/aiowebdav2/default.nix
index 98281b415439..b926a049bb86 100644
--- a/pkgs/development/python-modules/aiowebdav2/default.nix
+++ b/pkgs/development/python-modules/aiowebdav2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebdav2";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpbede";
     repo = "aiowebdav2";
     tag = "v${version}";
-    hash = "sha256-nhQmbONNgvpjnVpRDrgMldlscmn9f/lkB+rlaY/NPpY=";
+    hash = "sha256-AyU0THuwD9yPDtQMWyA6V5iRoGQ6QJKfPPWth7eW2sM=";
   };
 
   nativeBuildInputs = [
