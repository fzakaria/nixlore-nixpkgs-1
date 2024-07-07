From: "hand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] edit package.nix
Date: Sun, 07 Jul 2024 09:08:47 +0000
Message-ID: <325215.patch.e7f605fa44c9@nixpkgs.nixlore.dev>
In-Reply-To: <325215@nixpkgs.nixlore.dev>
References: <325215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325215/commits/e7f605fa44c9acd398571194c6c20f4fe3cdab8d
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pollymc-unwrapped/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
index 7a5af5bf0101..3f8cf2accc10 100644
--- a/pkgs/by-name/po/pollymc-unwrapped/package.nix
+++ b/pkgs/by-name/po/pollymc-unwrapped/package.nix
@@ -110,10 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/fn2006/PollyMC";
     changelog = "https://github.com/fn2006/PollyMC/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      # fn2006
-      # ^ maybe i'll be here 
-    ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "pollymc";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
