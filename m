From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.grpcio: 1.73.0 -> 1.73.1
Date: Thu, 26 Jun 2025 08:36:59 +0000
Message-ID: <420163.patch.5ffe03129066@nixpkgs.nixlore.dev>
In-Reply-To: <420163@nixpkgs.nixlore.dev>
References: <420163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420163/commits/5ffe0312906664bf012f06d04db39c33295c64e5
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 80e0b6500e5d..4fab1bb0b8cc 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -18,14 +18,14 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio";
-  version = "1.73.0";
+  version = "1.73.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-OvTDCRin8NOd5QDRElX42dpPMOlKIDPnD+KnIOGEvY4=";
+    hash = "sha256-f84s0cDBEWzzhQVk6/wyZPunXTx0p0FDc/EjjqNl74c=";
   };
 
   outputs = [
