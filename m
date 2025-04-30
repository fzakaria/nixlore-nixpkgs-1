From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blessed: 1.20.0 -> 1.21.0
Date: Wed, 30 Apr 2025 08:46:53 +0000
Message-ID: <402995.patch.0955f97891a0@nixpkgs.nixlore.dev>
In-Reply-To: <402995@nixpkgs.nixlore.dev>
References: <402995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402995/commits/0955f97891a0c6532c26624d45e38ec8379a4e3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blessed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
index 6bb56aaab30e..2e416b2403eb 100644
--- a/pkgs/development/python-modules/blessed/default.nix
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "blessed";
-  version = "1.20.0";
+  version = "1.21.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LN1n+HRuBI8A30eiiA9NasvNs5kDG2BONLqPcdV4doA=";
+    hash = "sha256-7Oi7xHWKuRdkUvTjpxnXAIjrVzl5jNVYLJ4F8qKDN+w=";
   };
 
   nativeCheckInputs = [
