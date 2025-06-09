From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erigon: 3.0.4 -> 3.0.7-testing1
Date: Mon, 09 Jun 2025 19:16:25 +0000
Message-ID: <415384.patch.3ab3c54f580a@nixpkgs.nixlore.dev>
In-Reply-To: <415384@nixpkgs.nixlore.dev>
References: <415384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415384/commits/3ab3c54f580aa80d8e865746746493d800915cbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/erigon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index ba1b6370a815..c20a7cbef126 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -7,7 +7,7 @@
 
 let
   pname = "erigon";
-  version = "3.0.4";
+  version = "3.0.7-testing1";
 in
 buildGoModule {
   inherit pname version;
@@ -16,11 +16,11 @@ buildGoModule {
     owner = "ledgerwatch";
     repo = "erigon";
     rev = "v${version}";
-    hash = "sha256-MQpHRlKxWCBD2Tj9isxMKwvYBy9HtDkQPyKPse8uB3g=";
+    hash = "sha256-NHfKhrQU+vCZdiVszmNSuMd9kHnluUACNPd78FJTaKs=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-ocnq97cMsiMgDTZhwZ/fiGzaHiSAiJckPwWZu2q3f58=";
+  vendorHash = "sha256-xidL8ZFTzQThxWYKiE7gkvgGSvS8mIZlR3nosmUex9U=";
   proxyVendor = true;
 
   # Build errors in mdbx when format hardening is enabled:
