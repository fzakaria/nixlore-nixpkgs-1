From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.grpcio: 1.72.0 -> 1.73.0
Date: Sun, 08 Jun 2025 18:54:05 +0000
Message-ID: <415088.patch.4f39940f7cf5@nixpkgs.nixlore.dev>
In-Reply-To: <415088@nixpkgs.nixlore.dev>
References: <415088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415088/commits/4f39940f7cf5ff18ea46bd4d83d04c0ca94ab26e
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 0b84dccda641..80e0b6500e5d 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -18,14 +18,14 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio";
-  version = "1.72.0";
+  version = "1.73.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ba7pvpWKWA4WnhqomHOHvNi+btf8XCo6BItqK5EUc80=";
+    hash = "sha256-OvTDCRin8NOd5QDRElX42dpPMOlKIDPnD+KnIOGEvY4=";
   };
 
   outputs = [
