From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.torchio: 0.20.6 -> 0.20.16
Date: Wed, 02 Jul 2025 16:08:30 +0000
Message-ID: <421832.patch.e68656253dd5@nixpkgs.nixlore.dev>
In-Reply-To: <421832@nixpkgs.nixlore.dev>
References: <421832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421832/commits/e68656253dd5915115c2ab676410963e90bd2ae9
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchio/default.nix b/pkgs/development/python-modules/torchio/default.nix
index 6b5db6ffa925..8422d436f686 100644
--- a/pkgs/development/python-modules/torchio/default.nix
+++ b/pkgs/development/python-modules/torchio/default.nix
@@ -9,6 +9,7 @@
 
   # dependencies
   deprecated,
+  einops,
   matplotlib,
   nibabel,
   numpy,
@@ -28,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "torchio";
-  version = "0.20.6";
+  version = "0.20.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TorchIO-project";
     repo = "torchio";
     tag = "v${version}";
-    hash = "sha256-240MM9w0AdhaUp70JrkmKGQI1abrFrbfybCF4wYX8fg=";
+    hash = "sha256-BWn4Kg44mMfUs4wtajYZTH6TATWxLVifCfZKfql/hdI=";
   };
 
   build-system = [
@@ -44,6 +45,7 @@ buildPythonPackage rec {
 
   dependencies = [
     deprecated
+    einops
     humanize
     nibabel
     numpy
