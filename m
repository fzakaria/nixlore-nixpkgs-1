From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] d2: 0.9.0 -> 0.11.0
Date: Fri, 11 Dec 2026 19:55:54 +0000
Message-ID: <600987.patch.a5184db8b550@nixpkgs.nixlore.dev>
In-Reply-To: <600987@nixpkgs.nixlore.dev>
References: <600987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600987/commits/a5184db8b5501d5b661fb729fbdf479fada5578e
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211195554.BKdq7OhhhgEB_TkzskcYRQZiHA-5-DyoL_gHMv7bEt0@z>

---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index b83f10b1a9b4..cbb2f22bd4bb 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -10,20 +10,20 @@
 
 buildGo127Module (finalAttrs: {
   pname = "d2";
-  version = "0.9.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "d2lang";
     repo = "d2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HhCktLU43Y/uje038axwO7tNqO353mV/JID223sBtd8=";
+    hash = "sha256-sqGrKbANXFSGcfQPLF420gBF9Q4AHmWFAuaTXCfYokY=";
   };
 
   # d2renderers/d2raster's TestRasterPackageHasNoIOCapabilities shells out to
   # `go list -mod=readonly -deps`, which bypasses the vendor directory and needs
   # a populated module cache.
   proxyVendor = true;
-  vendorHash = "sha256-6rrFjboeJ2Qln5TxbsJKmyTclIh1gz1X91g5IFjbMKo=";
+  vendorHash = "sha256-eX1yjG2AyaCPJkXTtIQtWQGykgutPCU17MMzqkpaf50=";
 
   excludedPackages = [
     "./ci"
