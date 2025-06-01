From: "Tommimon" <37435103+Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.modularcalculator: 1.4.3 -> 1.5.0
Date: Sun, 01 Jun 2025 09:01:39 +0000
Message-ID: <412879.patch.46ece3951214@nixpkgs.nixlore.dev>
In-Reply-To: <412879@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879/commits/46ece3951214f66dbab5c03bbe3c17f9eadbc815
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modularcalculator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
index 64c34789ee26..98ec1b105d62 100644
--- a/pkgs/development/python-modules/modularcalculator/default.nix
+++ b/pkgs/development/python-modules/modularcalculator/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "modularcalculator";
-  version = "1.4.3";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JordanL2";
     repo = "ModularCalculator";
     tag = version;
-    hash = "sha256-ZgGuw/+/GtsKxGHjinDxNs/bZZG/Du3GA9/oe+YqKyQ=";
+    hash = "sha256-crhpVWCMHIry3gu1hImMEbqjuwUdLUhKPcMc9Gua8f8=";
   };
 
   nativeBuildInputs = [
