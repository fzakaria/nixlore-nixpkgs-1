From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lottie: 0.7.0 -> 0.7.1
Date: Wed, 04 Dec 2024 07:40:04 +0000
Message-ID: <361686.patch.f04f58809dab@nixpkgs.nixlore.dev>
In-Reply-To: <361686@nixpkgs.nixlore.dev>
References: <361686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361686/commits/f04f58809dab6715e460973eaae2a085474c776d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
