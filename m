From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/graphical-desktop: set xdg.sounds, too
Date: Tue, 16 Jul 2024 17:30:20 +0000
Message-ID: <327703.patch.630342991a3b@nixpkgs.nixlore.dev>
In-Reply-To: <327703@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703/commits/630342991a3bfc54afb6d925c59ca1939f8611aa
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/graphical-desktop.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index 7f1e9b39210c..1f0c4954bd1f 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -68,6 +68,7 @@ in
       menus.enable = true;
       mime.enable = true;
       icons.enable = true;
+      sounds.enable = true;
     };
   };
 }
