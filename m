From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.rtl8821ce: remove hhm from maintainers
Date: Mon, 17 Feb 2025 23:19:15 +0000
Message-ID: <382972.patch.4aed11df255f@nixpkgs.nixlore.dev>
In-Reply-To: <382972@nixpkgs.nixlore.dev>
References: <382972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382972/commits/4aed11df255f1ccc1821455b7bce3437e296e70a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to several years of inactivity

(cherry picked from commit 686d5b17e4a8ef56317eeb0011ea10ab5d78b387)
---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index f71b76d297ca..fd4eb273f613 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -41,10 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/tomaspinho/rtl8821ce";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      hhm
-      defelo
-    ];
+    maintainers = with lib.maintainers; [ defelo ];
     broken =
       stdenv.hostPlatform.isAarch64
       || ((lib.versions.majorMinor kernel.version) == "5.4" && kernel.isHardened);
