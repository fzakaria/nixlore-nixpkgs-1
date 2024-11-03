From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cronsim: 2.5 -> 2.6
Date: Sun, 03 Nov 2024 03:16:47 +0000
Message-ID: <353269.patch.783303dc3124@nixpkgs.nixlore.dev>
In-Reply-To: <353269@nixpkgs.nixlore.dev>
References: <353269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353269/commits/783303dc312420a21bc7c364f360dbdff120eee8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cronsim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cronsim/default.nix b/pkgs/development/python-modules/cronsim/default.nix
index 2ecb45c3a73a..f924a13dc253 100644
--- a/pkgs/development/python-modules/cronsim/default.nix
+++ b/pkgs/development/python-modules/cronsim/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "cronsim";
-  version = "2.5";
+  version = "2.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "cuu508";
     repo = "cronsim";
     rev = "refs/tags/${version}";
-    hash = "sha256-TSVFkMCMmrMXaPJPPNjIML+z98i1iIYuKH7hHiZnJkg=";
+    hash = "sha256-WJ3v2cqAKZkXp1u8xJ0aFuyHPq0gn24DRxpnq5cH/90=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
