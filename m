From: "notohh" <github@notohh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gale: add maintainer notohh
Date: Sun, 13 Jul 2025 16:23:11 +0000
Message-ID: <424855.patch.12de190b5fc9@nixpkgs.nixlore.dev>
In-Reply-To: <424855@nixpkgs.nixlore.dev>
References: <424855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424855/commits/12de190b5fc98502a6cc89bc9e646de71167800d
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 96e1844c5648..fdd438810854 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -67,7 +67,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/Kesomannen/gale";
     license = lib.licenses.gpl3Only;
     mainProgram = "gale";
-    maintainers = with lib.maintainers; [ tomasajt ];
+    maintainers = with lib.maintainers; [
+      tomasajt
+      notohh
+    ];
     platforms = lib.platforms.linux;
   };
 })
