From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] homebox: add tebriel as maintainer
Date: Sun, 29 Jun 2025 20:07:32 +0000
Message-ID: <421105.patch.c90112d30421@nixpkgs.nixlore.dev>
In-Reply-To: <421105@nixpkgs.nixlore.dev>
References: <421105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421105/commits/c90112d30421d5037860f61567a1d3781ca3f936
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index fe2efd8e1f1f..5cdacc8b1a81 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -95,7 +95,10 @@ buildGoModule {
     mainProgram = "api";
     homepage = "https://homebox.software/";
     description = "Inventory and organization system built for the Home User";
-    maintainers = with lib.maintainers; [ patrickdag ];
+    maintainers = with lib.maintainers; [
+      patrickdag
+      tebriel
+    ];
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.linux;
   };
