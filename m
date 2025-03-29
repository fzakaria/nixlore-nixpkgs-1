From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] komikku: 1.72.0 -> 1.76.1
Date: Sat, 29 Mar 2025 04:11:27 +0000
Message-ID: <394181.patch.216c19280aba@nixpkgs.nixlore.dev>
In-Reply-To: <394181@nixpkgs.nixlore.dev>
References: <394181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394181/commits/216c19280abab573b3448f0985a3172963c3d9c9
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/valos/Komikku/compare/v1.72.0...v1.76.1

Changelog: https://codeberg.org/valos/Komikku/releases/tag/v1.76.1
---
 pkgs/by-name/ko/komikku/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index f63d9f808d95..e801360970fe 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -23,15 +23,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.72.0";
+  version = "1.76.1";
   pyproject = false;
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "valos";
     repo = "Komikku";
-    rev = "v${version}";
-    hash = "sha256-Kdt4nEWdxfZB7rmPbCegbj4abfv1nMSvAAC6mmUcv44=";
+    tag = "v${version}";
+    hash = "sha256-js9mywNlv13ZDmvoBt9yuXJePaSuKOimek3uNlVIeHM=";
   };
 
   nativeBuildInputs = [
@@ -57,7 +57,7 @@ python3.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python3.pkgs; [
     beautifulsoup4
     brotli
-    colorthief
+    modern-colorthief
     dateparser
     emoji
     keyring
