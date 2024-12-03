From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pueblo: 0.0.9 -> 0.0.10
Date: Tue, 03 Dec 2024 12:54:06 +0000
Message-ID: <361440.patch.42ad9d42a422@nixpkgs.nixlore.dev>
In-Reply-To: <361440@nixpkgs.nixlore.dev>
References: <361440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361440/commits/42ad9d42a4221605465edf6adae2787458d7f48b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pueblo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pueblo/default.nix b/pkgs/development/python-modules/pueblo/default.nix
index bbc2d480d924..2c5d4690d401 100644
--- a/pkgs/development/python-modules/pueblo/default.nix
+++ b/pkgs/development/python-modules/pueblo/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pueblo";
-  version = "0.0.9";
+  version = "0.0.10";
   pyproject = true;
 
   # This tarball doesn't include tests unfortuneatly, and the GitHub tarball
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   # should work for us as well.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ea5tzutZtuf1a5s46JJND6ovKi3C5UruR8e1RZucPRc=";
+    hash = "sha256-7uFLlApTR58KiV7yRydo37RsVE4QPvTbjgYNEG64mUo=";
   };
 
   nativeBuildInputs = [
