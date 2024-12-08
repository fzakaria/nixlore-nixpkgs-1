From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy: 11.0.1 -> 11.0.2
Date: Sun, 08 Dec 2024 23:36:22 +0000
Message-ID: <363405.patch.4938994d06b0@nixpkgs.nixlore.dev>
In-Reply-To: <363405@nixpkgs.nixlore.dev>
References: <363405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363405/commits/4938994d06b0efc4a20ee01aeb9fdf1cd9ccb24e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 188ac2bf8ac8d634872cedb25f6f66652e66d98e)
---
 pkgs/development/python-modules/mitmproxy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 622bfb0bc4e0..6248d2e0d47e 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "11.0.1";
+  version = "11.0.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -53,8 +53,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-1yqR82YpHD5Z2Ufa/8T0htjLm2s+fhBN5BfKGHCGnEw=";
+    tag = "v${version}";
+    hash = "sha256-qcsPOISQjHVHh4TrQ/UihZaxB/jWBfq7AVI4U1gQPVs=";
   };
 
   pythonRelaxDeps = [
