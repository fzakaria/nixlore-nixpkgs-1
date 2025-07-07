From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apko: update changelog attr
Date: Mon, 07 Jul 2025 09:23:51 +0000
Message-ID: <423155.patch.7c1c76a29182@nixpkgs.nixlore.dev>
In-Reply-To: <423155@nixpkgs.nixlore.dev>
References: <423155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423155/commits/7c1c76a2918219d4db375f04253d3b74ed2bcf4a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

News file hasn't been updated. Changes are documented in releases.
---
 pkgs/by-name/ap/apko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index dea7ec686877..aaecbb65fdf5 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -85,7 +85,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://apko.dev/";
-    changelog = "https://github.com/chainguard-dev/apko/blob/main/NEWS.md";
+    changelog = "https://github.com/chainguard-dev/apko/releases/tag/v${finalAttrs.version}";
     description = "Build OCI images using APK directly without Dockerfile";
     mainProgram = "apko";
     license = lib.licenses.asl20;
