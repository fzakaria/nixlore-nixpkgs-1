From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] distribution: add katexochen as maintainer
Date: Fri, 08 Nov 2024 08:58:07 +0000
Message-ID: <354430.patch.910a10db55e9@nixpkgs.nixlore.dev>
In-Reply-To: <354430@nixpkgs.nixlore.dev>
References: <354430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354430/commits/910a10db55e98f97a5c4b1436de6ee68c3601a58
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/di/distribution/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index c88851553530..1db56b79cbde 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -45,7 +45,7 @@ buildGoModule rec {
     homepage = "https://distribution.github.io/distribution/";
     changelog = "https://github.com/distribution/distribution/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ katexochen ];
     mainProgram = "registry";
     platforms = platforms.unix;
   };
