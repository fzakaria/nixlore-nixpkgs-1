From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.line-profiler: 4.1.3 -> 4.2.0
Date: Wed, 04 Dec 2024 15:32:07 +0000
Message-ID: <361793.patch.6eceecf590a2@nixpkgs.nixlore.dev>
In-Reply-To: <361793@nixpkgs.nixlore.dev>
References: <361793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361793/commits/6eceecf590a2a896b0349b7503668bc946dcac49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/line-profiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/line-profiler/default.nix b/pkgs/development/python-modules/line-profiler/default.nix
index dce3a93374e0..11d65dd7c148 100644
--- a/pkgs/development/python-modules/line-profiler/default.nix
+++ b/pkgs/development/python-modules/line-profiler/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "line-profiler";
-  version = "4.1.3";
+  version = "4.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6" || isPyPy;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "line_profiler";
     inherit version;
-    hash = "sha256-5fESPDZywyGLoGPCO9ZKURWeRGSf7WeAuZPHgfte0xg=";
+    hash = "sha256-CeEPJfh2UUOAs/rubek/sMIoq7qFgguhpZHds+tFGpY=";
   };
 
   nativeBuildInputs = [
