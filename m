From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.virt-firmware: add setuptools to propagatedBuildInputs
Date: Sun, 24 Dec 2023 00:28:46 +0000
Message-ID: <276402.patch.3959fb9e4cc2@nixpkgs.nixlore.dev>
In-Reply-To: <276402@nixpkgs.nixlore.dev>
References: <276402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276402/commits/3959fb9e4cc2fc1ff72923dfde732a95d5ad60df
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for pkg_resources
---
 pkgs/development/python-modules/virt-firmware/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/virt-firmware/default.nix b/pkgs/development/python-modules/virt-firmware/default.nix
index aeaca734587d..108fe7966fd5 100644
--- a/pkgs/development/python-modules/virt-firmware/default.nix
+++ b/pkgs/development/python-modules/virt-firmware/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   pytestFlagsArray = ["tests/tests.py"];
 
   propagatedBuildInputs = [
+    setuptools
     cryptography
     pefile
   ];
