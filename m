From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugit: 5.8 -> 5.9
Date: Thu, 17 Apr 2025 00:08:38 +0000
Message-ID: <399341.patch.9bbde8fb0a64@nixpkgs.nixlore.dev>
In-Reply-To: <399341@nixpkgs.nixlore.dev>
References: <399341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399341/commits/9bbde8fb0a64e421f8723c35f4e0070d624d2c9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ug/ugit/package.nix b/pkgs/by-name/ug/ugit/package.nix
index b34d6a767f55..01232cf847dd 100644
--- a/pkgs/by-name/ug/ugit/package.nix
+++ b/pkgs/by-name/ug/ugit/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ugit";
-  version = "5.8";
+  version = "5.9";
 
   src = fetchFromGitHub {
     owner = "Bhupesh-V";
     repo = "ugit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WnEyS2JKH6rrsYOeGEwughWq2LKrHPSjio3TOI0Xm4g=";
+    hash = "sha256-MufnBUVjEpEpZ/zyzo2e/hj+XJlikSSaXFwscCdaU48=";
   };
 
   strictDeps = true;
