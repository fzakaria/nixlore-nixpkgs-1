From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.manuel: 1.12.4 -> 1.13.0
Date: Wed, 04 Dec 2024 11:20:59 +0000
Message-ID: <361731.patch.bedca36b94bc@nixpkgs.nixlore.dev>
In-Reply-To: <361731@nixpkgs.nixlore.dev>
References: <361731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361731/commits/bedca36b94bcd80b363049c67b6e67e656a8fc6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manuel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index 89a7dc660532..52aede44e28c 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "manuel";
-  version = "1.12.4";
+  version = "1.13.0";
   format = "setuptools";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-A5Wq32mR+SSseVz61Z2l3AYYcyqMxYrQ9HSWWrco9/Q=";
+    hash = "sha256-XWMSDej6bZJ3gLaa4oqj6dFmmxCvPTJ4Xz+6EaW+iFo=";
   };
 
   patches = lib.optionals (lib.versionAtLeast python.version "3.11") [
