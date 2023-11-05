From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.treq: 22.2.0 -> 23.11.0
Date: Sun, 05 Nov 2023 16:06:56 +0000
Message-ID: <265680.patch.bd67762ed1a9@nixpkgs.nixlore.dev>
In-Reply-To: <265680@nixpkgs.nixlore.dev>
References: <265680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265680/commits/bd67762ed1a91e25dd017849ef452327e1f7f4e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
index 540e52f0793b..a7e5bdaadff2 100644
--- a/pkgs/development/python-modules/treq/default.nix
+++ b/pkgs/development/python-modules/treq/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "treq";
-  version = "22.2.0";
+  version = "23.11.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-33V+PxQfx4Lt4HamBFIRlP/LQPomRc9I5aNwYDB/Uuw=";
+    hash = "sha256-CRT/kp/RYyzhZ5cjUmD4vBnSD/fEWcHeq9ZbjGjL6sU=";
   };
 
   propagatedBuildInputs = [
