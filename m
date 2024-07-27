From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.whool: 1.0.1 -> 1.2
Date: Sat, 27 Jul 2024 15:48:19 +0000
Message-ID: <330443.patch.8e28059468e6@nixpkgs.nixlore.dev>
In-Reply-To: <330443@nixpkgs.nixlore.dev>
References: <330443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330443/commits/8e28059468e624ae598228be30a85193fd867b7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
index 60cb6bf111f9..3d440d73ee26 100644
--- a/pkgs/development/python-modules/whool/default.nix
+++ b/pkgs/development/python-modules/whool/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "whool";
-  version = "1.0.1";
+  version = "1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbidoul";
     repo = "whool";
     rev = "refs/tags/v${version}";
-    hash = "sha256-skJoMDIgZgRjfp4tsc6TKYVe09XBvg8Fk2BQfqneCYI=";
+    hash = "sha256-uIHtygDeFbtIZLn0YwGzAHD7B+EZQ3JAovuNMZ5YMxc=";
   };
 
   build-system = [ hatch-vcs ];
