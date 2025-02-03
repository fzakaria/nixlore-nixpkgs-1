From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] !fixup asserions
Date: Mon, 03 Feb 2025 01:56:13 +0000
Message-ID: <378998.patch.a58b67a519c8@nixpkgs.nixlore.dev>
In-Reply-To: <378998@nixpkgs.nixlore.dev>
References: <378998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378998/commits/a58b67a519c8b1aa399d69303fc1be6e3689a4c3
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index aba814383be0..b7bb8531f9bf 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -173,7 +173,7 @@ in
         message = "You need to either specify services.klipper.settings or services.klipper.configFile.";
       }
       {
-        assertion = (cfg.configFile != null) && (cfg.extraSettings != null);
+        assertion = (cfg.configFile != null) && (cfg.extraSettings != "");
         message = "You can't use services.klipper.extraSettings with services.klipper.configFile.";
       }
     ];
