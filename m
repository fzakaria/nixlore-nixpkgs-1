From: "iqubic" <avi.caspe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] archipelago: add iqubic as a maintainer
Date: Mon, 14 Jul 2025 03:19:54 +0000
Message-ID: <424980.patch.5bfca71fd2b3@nixpkgs.nixlore.dev>
In-Reply-To: <424980@nixpkgs.nixlore.dev>
References: <424980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424980/commits/5bfca71fd2b36f9535aab78d65983a2e243fe4ec
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archipelago/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
index 07414957532e..e0cd0fcaac95 100644
--- a/pkgs/by-name/ar/archipelago/package.nix
+++ b/pkgs/by-name/ar/archipelago/package.nix
@@ -40,7 +40,10 @@ appimageTools.wrapType2 {
     changelog = "https://github.com/ArchipelagoMW/Archipelago/releases/tag/${version}";
     license = lib.licenses.mit;
     mainProgram = "archipelago";
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = with lib.maintainers; [
+      pyrox0
+      iqubic
+    ];
     platforms = lib.platforms.linux;
   };
 }
