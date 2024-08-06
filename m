From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.miniaudio: 1.60 -> 1.61
Date: Tue, 06 Aug 2024 12:37:54 +0000
Message-ID: <332717.patch.f915a450badd@nixpkgs.nixlore.dev>
In-Reply-To: <332717@nixpkgs.nixlore.dev>
References: <332717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332717/commits/f915a450baddf49851d1e3f628cdfccb17907e9b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irmen/pyminiaudio/compare/refs/tags/v1.60...v1.61

Changelog: https://github.com/irmen/pyminiaudio/releases/tag/v1.61
---
 pkgs/development/python-modules/miniaudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index 527bd34728e8..e7e98b265e2d 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -24,14 +24,14 @@ let
 in
 buildPythonPackage rec {
   pname = "miniaudio";
-  version = "1.60";
+  version = "1.61";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irmen";
     repo = "pyminiaudio";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Bw9zq98RJmfp6KoZ43SNsh7vVrhUe6GNzcM4flxPJ60=";
+    hash = "sha256-H3o2IWGuMqLrJTzQ7w636Ito6f57WBtMXpXXzrZ7UD8=";
   };
 
   postPatch = ''
