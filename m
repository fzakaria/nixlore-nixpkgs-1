From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.polyfactory: 2.18.1-unstable-2024-12-22 -> 2.19.0
Date: Sun, 09 Feb 2025 03:36:32 +0000
Message-ID: <380528.patch.e4e0b39888ea@nixpkgs.nixlore.dev>
In-Reply-To: <380528@nixpkgs.nixlore.dev>
References: <380528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380528/commits/e4e0b39888eafbfa7274e9661bb238e2699c5c59
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polyfactory/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index d3e1fb11e33d..dccb8016bd49 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "polyfactory";
-  version = "2.18.1-unstable-2024-12-22";
+  version = "2.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "litestar-org";
     repo = "polyfactory";
-    rev = "d6a886a4f3b33c77774e14ec190531128ce504c2";
-    hash = "sha256-w13pgxVAUY/THSpwktqVgfQiGeSar9iGpzXeWv6I/vA=";
+    tag = "v${version}";
+    hash = "sha256-0VsH2J+vEk3cF7AYvirnXPupSLE2EGrp9FF+/EOWAbw=";
   };
 
   build-system = [ hatchling ];
