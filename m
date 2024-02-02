From: =?utf-8?q?Jakub_Ry=C5=A1ka?= <ryskajakub@seznam.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] correct suffix of asus/profile.conf to ron
Date: Fri, 02 Feb 2024 22:20:06 +0000
Message-ID: <285904.patch.a3bd74c67a2d@nixpkgs.nixlore.dev>
In-Reply-To: <285904@nixpkgs.nixlore.dev>
References: <285904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285904/commits/a3bd74c67a2d93d5bfa53c2b5bfcfb8d5dc39c4c
X-GitHub-Login: ryskajakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/asusd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
index ebbdea26c051..0a6d73ccf49f 100644
--- a/nixos/modules/services/hardware/asusd.nix
+++ b/nixos/modules/services/hardware/asusd.nix
@@ -86,7 +86,7 @@ in
         "asusd/anime.ron" = maybeConfig "anime.ron" cfg.animeConfig;
         "asusd/asusd.ron" = maybeConfig "asusd.ron" cfg.asusdConfig;
         "asusd/aura.ron" = maybeConfig "aura.ron" cfg.auraConfig;
-        "asusd/profile.conf" = maybeConfig "profile.ron" cfg.profileConfig;
+        "asusd/profile.ron" = maybeConfig "profile.ron" cfg.profileConfig;
         "asusd/fan_curves.ron" = maybeConfig "fan_curves.ron" cfg.fanCurvesConfig;
         "asusd/asusd_user_ledmodes.ron" = maybeConfig "asusd_user_ledmodes.ron" cfg.userLedModesConfig;
       };
