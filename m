From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kneaddata: 0.7.7-alpha -> 0.12.1
Date: Wed, 15 Jan 2025 07:43:03 +0000
Message-ID: <373951.patch.00c56bc4ecdf@nixpkgs.nixlore.dev>
In-Reply-To: <373951@nixpkgs.nixlore.dev>
References: <373951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373951/commits/00c56bc4ecdf86ddd280cb235f9855667a976987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kneaddata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kneaddata/default.nix b/pkgs/development/python-modules/kneaddata/default.nix
index f63218afaa42..310d3ad10164 100644
--- a/pkgs/development/python-modules/kneaddata/default.nix
+++ b/pkgs/development/python-modules/kneaddata/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "kneaddata";
-  version = "0.7.7-alpha";
+  version = "0.12.1";
   pyproject = true;
 
   dependencies = [ setuptools ];
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "biobakery";
     repo = "kneaddata";
     tag = version;
-    hash = "sha256-8pXabwMGNZETEXP0A31SInj37pvogyKpJAaAY7aTyns=";
+    hash = "sha256-biZ6lS0a81CBAAhTOb1Ol38/YagLqXA3AbMr2nBmSEw=";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
