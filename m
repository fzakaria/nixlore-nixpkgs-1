From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-docs: 1.15.0 -> 1.15.1
Date: Fri, 11 Dec 2026 19:02:48 +0000
Message-ID: <600961.patch.b6f12563c8cd@nixpkgs.nixlore.dev>
In-Reply-To: <600961@nixpkgs.nixlore.dev>
References: <600961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600961/commits/b6f12563c8cd82f5d0f8a24201a9017d1479aa01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-docs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helm-docs/package.nix b/pkgs/by-name/he/helm-docs/package.nix
index 03cbbf86dc71..65d129cfb561 100644
--- a/pkgs/by-name/he/helm-docs/package.nix
+++ b/pkgs/by-name/he/helm-docs/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helm-docs";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "norwoodj";
     repo = "helm-docs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9xxUAkyY08WbeB6rzElpxlOOZayFwQzgr+ePs0YW80A=";
+    hash = "sha256-ZBumGadRmEeiNazb1xQrRPbCUMepEiIrgYdCK2f6CrQ=";
   };
 
-  vendorHash = "sha256-jXRTovu2abQ/XLWVvdPWBhpyg1ipMNivM4THZEDGNhY=";
+  vendorHash = "sha256-SF9rgpMgFbmdvTReQ84VzrDYl4w0g2Qaz+y3mVv9Qu4=";
 
   subPackages = [ "cmd/helm-docs" ];
   ldflags = [
