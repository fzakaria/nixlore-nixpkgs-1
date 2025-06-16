From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bagit: 1.9b2 -> 1.9.0
Date: Mon, 16 Jun 2025 08:25:55 +0000
Message-ID: <417168.patch.32f3d1d8cba9@nixpkgs.nixlore.dev>
In-Reply-To: <417168@nixpkgs.nixlore.dev>
References: <417168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417168/commits/32f3d1d8cba96f9c5c4ff1a5aef80102e9108eb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bagit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bagit/default.nix b/pkgs/development/python-modules/bagit/default.nix
index 28e4bb4b41ab..9a04da723e4a 100644
--- a/pkgs/development/python-modules/bagit/default.nix
+++ b/pkgs/development/python-modules/bagit/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "bagit";
-  version = "1.9b2";
+  version = "1.9.0";
   pyproject = true;
   build-system = [
     setuptools
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "LibraryOfCongress";
     repo = "bagit-python";
-    rev = "v${version}";
-    hash = "sha256-IkRMsCrtX8nS0nrxs5B9csMq1YrI75QLDuT8eTPILkw=";
+    tag = "v${version}";
+    hash = "sha256-gHilCG07BXL28vBOaqvKhEQw+9l/AkzZRQxucBTEDos=";
   };
 
   nativeBuildInputs = [
