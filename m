From: =?utf-8?q?Silas_Sch=C3=B6ffel?= <sils@sils.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/invidious-router: remove redundant "Enables" in description
Date: Sun, 02 Jun 2024 17:28:50 +0000
Message-ID: <316707.patch.039e6e75bd7b@nixpkgs.nixlore.dev>
In-Reply-To: <316707@nixpkgs.nixlore.dev>
References: <316707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316707/commits/039e6e75bd7bb2cd786ee0c7dd6eef8ac283edc3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37afbbb6022dd80f759e05c05c29f947d357f4ba)
---
 nixos/modules/services/misc/invidious-router.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/invidious-router.nix b/nixos/modules/services/misc/invidious-router.nix
index 33da7e96b523..cd90d32a2990 100644
--- a/nixos/modules/services/misc/invidious-router.nix
+++ b/nixos/modules/services/misc/invidious-router.nix
@@ -11,7 +11,7 @@ in {
   meta.maintainers = [lib.maintainers.s1ls];
 
   options.services.invidious-router = {
-    enable = lib.mkEnableOption "Enables the invidious-router service";
+    enable = lib.mkEnableOption "the invidious-router service";
     port = lib.mkOption {
       type = lib.types.port;
       default = 8050;
