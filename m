From: =?utf-8?q?Gy=C3=B6rgy_Kurucz?= <me@kuruczgy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fex: 2412 -> 2501
Date: Sat, 18 Jan 2025 01:08:00 +0000
Message-ID: <374691.patch.04ca0033384d@nixpkgs.nixlore.dev>
In-Reply-To: <374691@nixpkgs.nixlore.dev>
References: <374691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374691/commits/04ca0033384d094bb0a9707e2452a4e5fb389fc3
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 002fe3a70139..cc01318bfb1f 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -12,13 +12,13 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
   pname = "fex";
-  version = "2412";
+  version = "2501";
 
   src = fetchFromGitHub {
     owner = "FEX-Emu";
     repo = "FEX";
     tag = "FEX-${version}";
-    hash = "sha256-VwcfxdRMjE/yoe5q0p3j4FdEMOJdtq17moxiGWO+CN0=";
+    hash = "sha256-9YOKLck4LIhTiAz+aCkOR3Eo1v02GK/YTQ98MuBSihI=";
     fetchSubmodules = true;
   };
 
