From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.brian2: 2.8.0 -> 2.8.0.4
Date: Thu, 30 Jan 2025 15:18:06 +0000
Message-ID: <378008.patch.33662aec6447@nixpkgs.nixlore.dev>
In-Reply-To: <378008@nixpkgs.nixlore.dev>
References: <378008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378008/commits/33662aec644733a41ed5330dd929f1f0866ea761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brian2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
index 24b3bf9e6354..fa08a3b19337 100644
--- a/pkgs/development/python-modules/brian2/default.nix
+++ b/pkgs/development/python-modules/brian2/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "brian2";
-  version = "2.8.0";
+  version = "2.8.0.4";
   pyproject = true;
 
   # https://github.com/python/cpython/issues/117692
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1JSE58y1T0YLuFMgVv2qf7bZoLddeyoyxF2dzgsbuUg=";
+    hash = "sha256-DoJouwQoQ0GNObjm2xCqLOQG8BZb7xKQ9aIMmmXbjAg=";
   };
 
   patches = [
