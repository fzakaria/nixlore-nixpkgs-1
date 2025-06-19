From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.babelfont: 3.1.2 -> 3.1.3
Date: Thu, 19 Jun 2025 17:43:20 +0000
Message-ID: <418213.patch.6910d112ecba@nixpkgs.nixlore.dev>
In-Reply-To: <418213@nixpkgs.nixlore.dev>
References: <418213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418213/commits/6910d112ecba06fe1c690a131af9f308a1896ebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babelfont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/babelfont/default.nix b/pkgs/development/python-modules/babelfont/default.nix
index e6044ae99d3f..fe3beac36ac7 100644
--- a/pkgs/development/python-modules/babelfont/default.nix
+++ b/pkgs/development/python-modules/babelfont/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "babelfont";
-  version = "3.1.2";
+  version = "3.1.3";
   pyproject = true;
 
   # PyPI source tarballs omit tests, fetch from Github instead
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "simoncozens";
     repo = "babelfont";
     tag = "v${version}";
-    hash = "sha256-XNoyM3kjKRc0NWA94ufzC2DBzAsufJNJbzFDUbLu8Lc=";
+    hash = "sha256-wCJNJZqjMm0M00F9/kd/g97+DRdRPTn03Nk3rnh7me4=";
   };
 
   build-system = [
