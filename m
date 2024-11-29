From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.tldextract: 5.1.2 -> 5.1.3
Date: Fri, 29 Nov 2024 10:20:47 +0000
Message-ID: <360097.patch.469c1b56d73a@nixpkgs.nixlore.dev>
In-Reply-To: <360097@nixpkgs.nixlore.dev>
References: <360097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360097/commits/469c1b56d73add47194010de74ff61525bccc304
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/john-kurkowski/tldextract/compare/refs/tags/5.1.2...5.1.3

Changelog: https://github.com/john-kurkowski/tldextract/blob/5.1.3/CHANGELOG.md
(cherry picked from commit 975ae5ec7eb56363e35a60b7185053c9534b20b3)
---
 pkgs/development/python-modules/tldextract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index a4044fc8a0ce..8859822716dd 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "tldextract";
-  version = "5.1.2";
+  version = "5.1.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "john-kurkowski";
     repo = "tldextract";
     rev = "refs/tags/${version}";
-    hash = "sha256-rieDDSCit9UcMpCMs2X3+cCS41Wbrp4WWVMzKj/jwEM=";
+    hash = "sha256-gcgQGZS/dsTTC4Szpjreb2fAsVZxxOCE1erVvU1q4xM=";
   };
 
   nativeBuildInputs = [
