From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dllogger: 1.0.0 -> 1.1.0
Date: Wed, 02 Apr 2025 06:54:24 +0000
Message-ID: <395395.patch.3497b789670c@nixpkgs.nixlore.dev>
In-Reply-To: <395395@nixpkgs.nixlore.dev>
References: <395395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395395/commits/3497b789670cf764cbb4d0dd636a469af0cece8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dllogger/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dllogger/default.nix b/pkgs/development/python-modules/dllogger/default.nix
index 00a2b6b82a2c..b1a4bbfc4fe4 100644
--- a/pkgs/development/python-modules/dllogger/default.nix
+++ b/pkgs/development/python-modules/dllogger/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "dllogger";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "NVIDIA";
     repo = "dllogger";
     tag = "v${version}";
-    hash = "sha256-Hpr4yeRl+Dyaz6lRyH/5P6UQT184JEHPqgVlf4qHvOg=";
+    hash = "sha256-kT6FhAl4JZlFPdzKYopAJBurYVMaU5umn/qZADfPjkE=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Logging tool for deep learning";
     homepage = "https://github.com/NVIDIA/dllogger";
-    changelog = "https://github.com/NVIDIA/dllogger/releases/tag/v${version}";
+    changelog = "https://github.com/NVIDIA/dllogger/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ natsukium ];
   };
