From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] isobiscuit: version 0.3.13
Date: Mon, 17 Mar 2025 08:25:41 +0000
Message-ID: <390605.patch.29a1e596f950@nixpkgs.nixlore.dev>
In-Reply-To: <390605@nixpkgs.nixlore.dev>
References: <390605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390605/commits/29a1e596f950303c6ac9a451e2e3445e588b134e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix           | 2 +-
 pkgs/tools/virtualization/isobiscuit/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 870ac7d1342f..e8cd6093ae5a 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1rhd3gxp8wzvd16hb7yv9p8m842s2vw8s253nx2iqvqrqgm6hbih";
+    sha256 = "03ivhmh9ikc51mi2547m0my2fvgicgnnc40lqjgc8g276imfhq13";
   };
 
   propagatedBuildInputs = with python3Packages; [
diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index 870ac7d1342f..e8cd6093ae5a 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1rhd3gxp8wzvd16hb7yv9p8m842s2vw8s253nx2iqvqrqgm6hbih";
+    sha256 = "03ivhmh9ikc51mi2547m0my2fvgicgnnc40lqjgc8g276imfhq13";
   };
 
   propagatedBuildInputs = with python3Packages; [
