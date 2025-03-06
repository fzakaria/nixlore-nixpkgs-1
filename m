From: "Phyzait Lu" <i@phyzait.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/mi/minbrowser/package.nix
Date: Thu, 06 Mar 2025 13:59:29 +0000
Message-ID: <387603.patch.7cc7edcdbc12@nixpkgs.nixlore.dev>
In-Reply-To: <387603@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603/commits/7cc7edcdbc122598ff52013ac017f42eab27b101
X-GitHub-Login: hilaolu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/mi/minbrowser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minbrowser/package.nix b/pkgs/by-name/mi/minbrowser/package.nix
index 07bb397a83ed..e0636ddbcb12 100644
--- a/pkgs/by-name/mi/minbrowser/package.nix
+++ b/pkgs/by-name/mi/minbrowser/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "A fast, minimal browser that protects your privacy";
+    description = "Fast, minimal browser that protects your privacy";
     homepage = "https://github.com/minbrowser/min";
     changelog = "https://github.com/minbrowser/min/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
