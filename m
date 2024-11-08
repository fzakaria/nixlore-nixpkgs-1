From: "_luc" <lukas@luftamt-hersbruck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] ptouch-print: 1.5-unstable-2024-02-11 -> 1.7-unstable-2026-01-23
Date: Fri, 08 Nov 2024 22:40:41 +0000
Message-ID: <354622.patch.270415bf390c@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/270415bf390cbdabb6bdb7830bbc7e19af6b9944
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptouch-print/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index 1434c666886b..5c5437d69e72 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation {
   pname = "ptouch-print";
-  version = "1.5-unstable-2024-02-11";
+  version = "1.7-unstable-2026-01-23";
 
   src = fetchgit {
     url = "https://git.familie-radermacher.ch/linux/ptouch-print.git";
-    rev = "8aaeecd84b619587dc3885dd4fea4b7310c82fd4";
-    hash = "sha256-IIq3SmMfsgwSYbgG1w/wrBnFtb6xdFK2lkK27Qqk6mw=";
+    rev = "3e026ef26b48dda338bb983132494935d6aeb626";
+    hash = "sha256-LpBgZWpbOiEf+yA/fDNwsSPxkgMVLnOsrE65Q3lvhwg";
   };
 
   nativeBuildInputs = [
