From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.charset-normalizer: 3.5.1 -> 3.5.3
Date: Fri, 11 Dec 2026 23:29:54 +0000
Message-ID: <601086.patch.76de5ad5f087@nixpkgs.nixlore.dev>
In-Reply-To: <601086@nixpkgs.nixlore.dev>
References: <601086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601086/commits/76de5ad5f087edfc3043e55d5a215fe5dec62999
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/charset_normalizer/compare/3.5.1...3.5.3

Changelog: https://github.com/jawah/charset_normalizer/blob/3.5.3/CHANGELOG.md
---
 .../development/python-modules/charset-normalizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 4d5877b8b5bf..99c276f2a5f1 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "charset-normalizer";
-  version = "3.5.1";
+  version = "3.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "charset_normalizer";
     tag = finalAttrs.version;
-    hash = "sha256-zIN1y9HVwaCqixjRFLn6g/tz95E41m7t7j4eY5jNZMs=";
+    hash = "sha256-yRz/j6uAazRuVDIEE9PXCM/Nar4kSuGl2DR0OB313e0=";
   };
 
   build-system = [
