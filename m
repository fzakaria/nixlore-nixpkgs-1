From: "Treelar" <me@treelar.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heatshrink2: 0.12.0 -> 0.13.0
Date: Wed, 13 Nov 2024 23:25:09 +0000
Message-ID: <355772.patch.983779d4f9de@nixpkgs.nixlore.dev>
In-Reply-To: <355772@nixpkgs.nixlore.dev>
References: <355772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355772/commits/983779d4f9de8d20ceac9b891f7d6a954909beed
X-GitHub-Login: ninjawarrior1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/heatshrink2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
index 034857ba6361..24182bc73bd3 100644
--- a/pkgs/development/python-modules/heatshrink2/default.nix
+++ b/pkgs/development/python-modules/heatshrink2/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "heatshrink2";
-  version = "0.12.0";
+  version = "0.13.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     repo = "pyheatshrink";
     rev = "refs/tags/${version}";
     fetchSubmodules = true;
-    hash = "sha256-JthHYq78SYr49+sTNtLZ8GjtrHcr1dzXcPskTrb4M3o=";
+    hash = "sha256-gspMd3Fyxe2/GhZYdKjVcZXRlslay3jO4jZuVG79G44=";
   };
 
   pythonImportsCheck = [ "heatshrink2" ];
