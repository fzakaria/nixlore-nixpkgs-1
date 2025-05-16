From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: add myself as maintainer
Date: Fri, 16 May 2025 08:44:07 +0000
Message-ID: <407557.patch.0830607cd997@nixpkgs.nixlore.dev>
In-Reply-To: <407557@nixpkgs.nixlore.dev>
References: <407557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407557/commits/0830607cd99748d430be9351303c341a9631a62d
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetube/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index 87d829620a74..67bfda326e98 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -109,6 +109,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       alyaeanyx
       ryand56
       sigmasquadron
+      ddogfoodd
     ];
     badPlatforms = [
       # output app is called "Electron.app" while derivation expects "FreeTube.app"
