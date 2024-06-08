From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.repl-python-wakatime: 0.0.6 -> 0.0.11
Date: Sat, 08 Jun 2024 12:31:28 +0000
Message-ID: <318265.patch.c0b362cf31d0@nixpkgs.nixlore.dev>
In-Reply-To: <318265@nixpkgs.nixlore.dev>
References: <318265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318265/commits/c0b362cf31d05c95d38596888fc8e8b119f01ab3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/repl-python-wakatime/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/repl-python-wakatime/default.nix b/pkgs/development/python-modules/repl-python-wakatime/default.nix
index 929a51dbce98..d8f3f2c2945b 100644
--- a/pkgs/development/python-modules/repl-python-wakatime/default.nix
+++ b/pkgs/development/python-modules/repl-python-wakatime/default.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "repl-python-wakatime";
-  version = "0.0.6";
+  version = "0.0.11";
 in
 
 buildPythonPackage {
@@ -21,7 +21,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-s2UelniMn4+wWILbVIIKidRCFaOvo/nNNofA7yf2+9c=";
+    hash = "sha256-HoCdeo03Lf3g5Xg0GgAyWOu2PtGqy33vg5bQrfkEPkE=";
   };
 
   nativeBuildInputs = [
