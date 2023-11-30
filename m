From: "B4rc1" <10383737+B4rc1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/x11/window-managers/herbstluftwm.nix
Date: Thu, 30 Nov 2023 14:27:28 +0000
Message-ID: <271198.patch.19a7523965da@nixpkgs.nixlore.dev>
In-Reply-To: <271198@nixpkgs.nixlore.dev>
References: <271198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271198/commits/19a7523965da6b3594a4e66a0ae12f58757c6a74
X-GitHub-Login: B4rc1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/x11/window-managers/herbstluftwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index 21e5357cce57..e4bbd87b95b9 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -36,7 +36,7 @@ in
         in ''
           ${cfg.package}/bin/herbstluftwm ${configFileClause} &
           waitPID=$!
-          '';
+        '';
     };
     environment.systemPackages = [ cfg.package ];
   };
