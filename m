From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.sipyco: 1.4 -> 1.8
Date: Sun, 03 Nov 2024 02:49:21 +0000
Message-ID: <353265.patch.a9255964224a@nixpkgs.nixlore.dev>
In-Reply-To: <353265@nixpkgs.nixlore.dev>
References: <353265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353265/commits/a9255964224afc416cbfcff584403b06553cfefc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/m-labs/sipyco/compare/refs/tags/v1.4...v1.8

Changelog: https://github.com/m-labs/sipyco/releases/tag/v1.8
---
 pkgs/development/python-modules/sipyco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
index 438072e9b072..eb21ad5dfe89 100644
--- a/pkgs/development/python-modules/sipyco/default.nix
+++ b/pkgs/development/python-modules/sipyco/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "sipyco";
-  version = "1.4";
+  version = "1.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "m-labs";
     repo = "sipyco";
     rev = "refs/tags/v${version}";
-    hash = "sha256-sEYWtp11piUIa8YyuTOdFIIJ2GfcrUb+HEzPVKr4hW8=";
+    hash = "sha256-PPnAyDedUQ7Og/Cby9x5OT9wMkNGTP8GS53V6N/dk4w=";
   };
 
   propagatedBuildInputs = [ numpy ];
