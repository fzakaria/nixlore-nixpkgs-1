From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ckzg: 2.0.1 -> 2.1.0
Date: Tue, 18 Mar 2025 02:48:09 +0000
Message-ID: <390840.patch.2b75cbbf4174@nixpkgs.nixlore.dev>
In-Reply-To: <390840@nixpkgs.nixlore.dev>
References: <390840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390840/commits/2b75cbbf4174d15808d27ec362ba01ccd814e144
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ckzg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
index 135c354d1224..d9d1993eef1b 100644
--- a/pkgs/development/python-modules/ckzg/default.nix
+++ b/pkgs/development/python-modules/ckzg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "ckzg";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "c-kzg-4844";
     tag = "v${version}";
-    hash = "sha256-kOoodri80p5tz8RlMz6mqsZRAuXBxZm4vr+VWJEtfA0=";
+    hash = "sha256-gmH3JR05LkZvjYXf25Ar3rfh9DqabqJr7Vpe1QuRqNA=";
   };
 
   build-system = [ setuptools ];
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   meta = {
     description = "Minimal implementation of the Polynomial Commitments API for EIP-4844 and EIP-7594";
     homepage = "https://github.com/ethereum/c-kzg-4844";
-    changelog = "https://github.com/ethereum/c-kzg-4844/releases/tag/v${version}";
+    changelog = "https://github.com/ethereum/c-kzg-4844/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hellwolf ];
   };
