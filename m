From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lottie: 0.7.1 -> 0.7.2
Date: Sat, 03 May 2025 16:26:12 +0000
Message-ID: <403955.patch.e8fa99aa819a@nixpkgs.nixlore.dev>
In-Reply-To: <403955@nixpkgs.nixlore.dev>
References: <403955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403955/commits/e8fa99aa819ae250747d40c524c8f1fad2e17f16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lottie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lottie/default.nix b/pkgs/development/python-modules/lottie/default.nix
index 91f375d664e3..5edfc4058d2c 100644
--- a/pkgs/development/python-modules/lottie/default.nix
+++ b/pkgs/development/python-modules/lottie/default.nix
@@ -7,12 +7,12 @@
 }:
 buildPythonPackage rec {
   pname = "lottie";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-If05yOaLsfBDvVxmnDxgxwqc3lkCjTW8YV3e+S9CU2o=";
+    hash = "sha256-hTBKwVLNBCyf6YpSe10TajHG/iqs2FnOHFgYm7lG0Sc=";
   };
 
   build-system = [ setuptools ];
