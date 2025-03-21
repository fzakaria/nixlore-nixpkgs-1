From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glance: add v prefix to version
Date: Fri, 21 Mar 2025 01:08:18 +0000
Message-ID: <391711.patch.9277caf1e0f2@nixpkgs.nixlore.dev>
In-Reply-To: <391711@nixpkgs.nixlore.dev>
References: <391711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391711/commits/9277caf1e0f261828f50efdb93c2186c1e092fc1
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/gl/glance/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
index 8b396f77343f..681a27a30fb6 100644
--- a/pkgs/by-name/gl/glance/package.nix
+++ b/pkgs/by-name/gl/glance/package.nix
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/glanceapp/glance/internal/glance.buildVersion=${finalAttrs.version}"
+    "-X github.com/glanceapp/glance/internal/glance.buildVersion=v${finalAttrs.version}"
   ];
 
   excludedPackages = [ "scripts/build-and-ship" ];
