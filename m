From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lottie: 0.7.0 -> 0.7.1
Date: Wed, 04 Dec 2024 12:04:17 +0000
Message-ID: <361737.patch.ef84dacd02c3@nixpkgs.nixlore.dev>
In-Reply-To: <361737@nixpkgs.nixlore.dev>
References: <361737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361737/commits/ef84dacd02c350c8d9fc47e0f8f2f14a0ae9789a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f04f58809dab6715e460973eaae2a085474c776d)
---
 pkgs/development/python-modules/lottie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lottie/default.nix b/pkgs/development/python-modules/lottie/default.nix
index a1ced236e8c8..91f375d664e3 100644
--- a/pkgs/development/python-modules/lottie/default.nix
+++ b/pkgs/development/python-modules/lottie/default.nix
@@ -7,12 +7,12 @@
 }:
 buildPythonPackage rec {
   pname = "lottie";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-oyQvi6NwUfvddQPs0WggOgjkrybxe+LsygimSvHn08E=";
+    hash = "sha256-If05yOaLsfBDvVxmnDxgxwqc3lkCjTW8YV3e+S9CU2o=";
   };
 
   build-system = [ setuptools ];
