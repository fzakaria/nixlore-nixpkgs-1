From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python312Packages.grpcio: 1.69.0 -> 1.70.0
Date: Sat, 25 Jan 2025 12:57:14 +0000
Message-ID: <376694.patch.b5b0f37c7f28@nixpkgs.nixlore.dev>
In-Reply-To: <376694@nixpkgs.nixlore.dev>
References: <376694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376694/commits/b5b0f37c7f28c16d38bb2da1b9e7a747a13c2147
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
index 6d294ad9243c..9e5a11ee27e6 100644
--- a/pkgs/development/python-modules/grpcio/default.nix
+++ b/pkgs/development/python-modules/grpcio/default.nix
@@ -18,14 +18,14 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio";
-  version = "1.69.0";
+  version = "1.70.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k2+kQkG1N5xa/DROEmDUZ77klXR+r0eN6CW6snkdpvU=";
+    hash = "sha256-jRWEpo1ZIjMAJYgeY6bBtUzIEXKR04Lk+mkzm22RTFY=";
   };
 
   outputs = [
