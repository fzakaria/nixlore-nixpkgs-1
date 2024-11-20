From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mission-center: add getchoo to maintainers
Date: Wed, 20 Nov 2024 09:06:35 +0000
Message-ID: <357509.patch.d86a6878f542@nixpkgs.nixlore.dev>
In-Reply-To: <357509@nixpkgs.nixlore.dev>
References: <357509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357509/commits/d86a6878f54221ff5d1d4ddce0eb27864f1a472e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56e2eb4d1ae50f30acad6fa1fe0738b3d62adcde)
---
 pkgs/by-name/mi/mission-center/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index 4067bee90eda..3b2972df4d24 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -162,7 +162,10 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/mission-center-devs/mission-center";
     changelog = "https://gitlab.com/mission-center-devs/mission-center/-/releases/v${version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      getchoo
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "missioncenter";
   };
