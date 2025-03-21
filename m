From: "Ryota" <rytswd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Fri, 21 Mar 2025 02:59:11 +0000
Message-ID: <391725.patch.04174d953b1c@nixpkgs.nixlore.dev>
In-Reply-To: <391725@nixpkgs.nixlore.dev>
References: <391725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391725/commits/04174d953b1c367dcb5540c171f713d2bce78981
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/applications/video/obs-studio/plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index f867e31e74cc..3db4dc213b0f 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -16,7 +16,7 @@
 
   obs-3d-effect = callPackage ./obs-3d-effect.nix { };
 
-  obs-advanced-masks = callPackage ./obs-advanced-masks { };
+  obs-advanced-masks = callPackage ./obs-advanced-masks.nix { };
 
   obs-backgroundremoval = callPackage ./obs-backgroundremoval { };
 
