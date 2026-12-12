From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmium: 4.3.2 -> 4.4.0
Date: Sat, 12 Dec 2026 10:03:36 +0000
Message-ID: <601230.patch.e6cdde23914b@nixpkgs.nixlore.dev>
In-Reply-To: <601230@nixpkgs.nixlore.dev>
References: <601230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601230/commits/e6cdde23914b4c2ce94bc0deb816c63a52bf053d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osmium/default.nix b/pkgs/development/python-modules/osmium/default.nix
index c7140d3fc0f2..ce488d45bf1a 100644
--- a/pkgs/development/python-modules/osmium/default.nix
+++ b/pkgs/development/python-modules/osmium/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "osmium";
-  version = "4.3.2";
+  version = "4.4.0";
   pyproject = true;
 
   disabled = isPyPy;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "osmcode";
     repo = "pyosmium";
     tag = "v${version}";
-    hash = "sha256-Bwk/PKxzT2sP3HZihG4hXOPAnChr7BJwx6Z2d2+Y/20=";
+    hash = "sha256-vUiU9xGAC3yofjXAwdGM2waSpZu0IT2m/8FrrxiI24Q=";
   };
 
   build-system = [
