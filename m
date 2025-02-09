From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.plyara: 2.2.7 -> 2.2.8
Date: Sun, 09 Feb 2025 00:26:27 +0000
Message-ID: <380500.patch.c10ad6ec5a2f@nixpkgs.nixlore.dev>
In-Reply-To: <380500@nixpkgs.nixlore.dev>
References: <380500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380500/commits/c10ad6ec5a2f706ce64274742f7802a76f038f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plyara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
index f6e6e62c20c4..3b03163a52dd 100644
--- a/pkgs/development/python-modules/plyara/default.nix
+++ b/pkgs/development/python-modules/plyara/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "plyara";
-  version = "2.2.7";
+  version = "2.2.8";
   pyproject = true;
 
   disabled = pythonOlder "3.10"; # https://github.com/plyara/plyara: "Plyara requires Python 3.10+"
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6gYD9BePlxGvSUg9ENa7a9uzU0pOl+IJs8ZVRekDVHY=";
+    hash = "sha256-zmpb5r3BcveLsQ0uIgQJx2vUaz2p/0PlO76E0e7elwA=";
   };
 
   build-system = [
