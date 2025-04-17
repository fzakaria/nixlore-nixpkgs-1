From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-dl: 2.11.0 -> 3.0.0
Date: Thu, 17 Apr 2025 13:51:27 +0000
Message-ID: <399471.patch.a1db58fa8347@nixpkgs.nixlore.dev>
In-Reply-To: <399471@nixpkgs.nixlore.dev>
References: <399471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399471/commits/a1db58fa83473e79d8842f8058096c94ed6828e1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ihabunek/twitch-dl/blob/3.0.0/CHANGELOG.md
---
 pkgs/by-name/tw/twitch-dl/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index 52697924aa43..5bbfb1baed72 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -10,20 +10,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "twitch-dl";
-  version = "2.11.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihabunek";
     repo = "twitch-dl";
     tag = version;
-    hash = "sha256-L+IbcSUaxhTg2slNc5x1VJPnA5e2qrPEeWjspK2COAI=";
+    hash = "sha256-/TlJG6Mh8/Ax4bKKR/plhMMY2x6YXwcFP6zjClOPaD8=";
   };
 
-  pythonRelaxDeps = [
-    "m3u8"
-  ];
-
   nativeBuildInputs = [
     python3Packages.setuptools
     python3Packages.setuptools-scm
