From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cyipopt: add numpy to build-system
Date: Wed, 04 Dec 2024 12:07:33 +0000
Message-ID: <361738.patch.a4c0407f24c2@nixpkgs.nixlore.dev>
In-Reply-To: <361738@nixpkgs.nixlore.dev>
References: <361738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361738/commits/a4c0407f24c231f1194a10ab97b465b1b37547ba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyipopt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
index f549e065d9fd..bb20a06d77c4 100644
--- a/pkgs/development/python-modules/cyipopt/default.nix
+++ b/pkgs/development/python-modules/cyipopt/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
 
   build-system = [
     cython
+    numpy
     setuptools
   ];
 
