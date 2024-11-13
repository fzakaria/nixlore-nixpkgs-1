From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapiti: 3.2.0 -> 3.2.1
Date: Wed, 13 Nov 2024 06:13:21 +0000
Message-ID: <355594.patch.28ca8a8a38f1@nixpkgs.nixlore.dev>
In-Reply-To: <355594@nixpkgs.nixlore.dev>
References: <355594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355594/commits/28ca8a8a38f1822d59755aab0f65a06336db66b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wapiti-scanner/wapiti/compare/refs/tags/3.2.0...3.2.1

Changelog: https://github.com/wapiti-scanner/wapiti/blob/3.2.1/doc/ChangeLog_Wapiti
---
 pkgs/by-name/wa/wapiti/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index 8859044237b3..1896fa67c6e1 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "wapiti";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti";
     rev = "refs/tags/${version}";
-    hash = "sha256-Ekh31MXqxY6iSyQRX0YZ0Tl7DFhYqGtOepYS/VObZc0=";
+    hash = "sha256-28PGdaOhFz9onw3yFHtCbAxLmh7q0VLGNuyI1wcKLRQ=";
   };
 
   pythonRelaxDeps = true;
