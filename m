From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python312Packages.grpcio: 1.68.1 -> 1.69.0
Date: Fri, 10 Jan 2025 23:23:22 +0000
Message-ID: <372782.patch.6eea40ac74dc@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/6eea40ac74dc04981a0a52904ba6b6ed0d27d9ef
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 002d5dde36d6..6d294ad9243c 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -18,14 +18,14 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio";
-  version = "1.68.1";
+  version = "1.69.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RKhQLdXeZTrmpz4t5QpAHYQYTwMx0Kw9rrBE5m1cUFQ=";
+    hash = "sha256-k2+kQkG1N5xa/DROEmDUZ77klXR+r0eN6CW6snkdpvU=";
   };
 
   outputs = [
