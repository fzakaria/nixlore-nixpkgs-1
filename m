From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.pycomposefile: 0.0.30 -> 0.0.31
Date: Sun, 19 May 2024 15:33:24 +0000
Message-ID: <312925.patch.42ba7dfbef88@nixpkgs.nixlore.dev>
In-Reply-To: <312925@nixpkgs.nixlore.dev>
References: <312925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312925/commits/42ba7dfbef884198746a9af6a34510b9ef727ff2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycomposefile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycomposefile/default.nix b/pkgs/development/python-modules/pycomposefile/default.nix
index 2789fbb69d22..b504506c42b5 100644
--- a/pkgs/development/python-modules/pycomposefile/default.nix
+++ b/pkgs/development/python-modules/pycomposefile/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "pycomposefile";
-  version = "0.0.30";
+  version = "0.0.31";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     extension = "tar.gz";
-    hash = "sha256-GQopIO8F+G5iDz4NF2GTHCpXo4uqKHdHIzffacihylM=";
+    hash = "sha256-SYul81giQLUM1FdgfabKJyrbSu4xdoaWblcE87ZbBwg=";
   };
 
   nativeBuildInput = [
