From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] reposilite: add uku3lig to maintainers
Date: Tue, 11 Feb 2025 08:52:21 +0000
Message-ID: <381109.patch.1e983996bc55@nixpkgs.nixlore.dev>
In-Reply-To: <381109@nixpkgs.nixlore.dev>
References: <381109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381109/commits/1e983996bc5561ac5a45e9d53f4044207dcc4cc1
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f64a2edd836f0766107ec99ea58469f08585eb5)
---
 pkgs/by-name/re/reposilite/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 426da3db55eb..a0f78b2fc201 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/dzikoysk/reposilite";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jamalam ];
+    maintainers = with lib.maintainers; [
+      jamalam
+      uku3lig
+    ];
     inherit (jre_headless.meta) platforms;
     mainProgram = "reposilite";
   };
