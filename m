From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.fuse: 1.0.7 -> 1.0.9
Date: Sun, 12 Jan 2025 14:32:27 +0000
Message-ID: <373202.patch.c27cd9ea131b@nixpkgs.nixlore.dev>
In-Reply-To: <373202@nixpkgs.nixlore.dev>
References: <373202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373202/commits/c27cd9ea131bf1a4aaca7453d12c668c3d069cfa
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fuse-python/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fuse-python/default.nix b/pkgs/development/python-modules/fuse-python/default.nix
index 59b6ec451d4f..092ff612b318 100644
--- a/pkgs/development/python-modules/fuse-python/default.nix
+++ b/pkgs/development/python-modules/fuse-python/default.nix
@@ -10,12 +10,13 @@
 
 buildPythonPackage rec {
   pname = "fuse-python";
-  version = "1.0.7";
+  version = "1.0.9";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MhiAY2UkCM1HKuu2+S0135LIu0IAk3H4yJJ7s35r3Rs=";
+    inherit version;
+    pname = "fuse_python";
+    hash = "sha256-ntWVd8NqshjXAKooOfAh8SwlKzVxhgV1crmOGbwqhYk=";
   };
 
   postPatch = ''
