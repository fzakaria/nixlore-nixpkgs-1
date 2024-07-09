From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] Revert "[Backport release 24.05] nixos/snapper: add snapper opts"
Date: Tue, 09 Jul 2024 11:18:22 +0000
Message-ID: <325812.patch.ce05c27abc16@nixpkgs.nixlore.dev>
In-Reply-To: <325812@nixpkgs.nixlore.dev>
References: <325812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325812/commits/ce05c27abc168116ceaea76bcde976528375cb64
X-GitHub-Login: trsteel88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 48 -------------------------
 1 file changed, 48 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 24ffc41aedaa..a42fca5b6028 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -78,54 +78,6 @@ let
         Defines whether hourly snapshots should be created.
       '';
     };
-
-    TIMELINE_LIMIT_HOURLY = mkOption {
-      type = types.str;
-      default = "10";
-      description = ''
-        Limits for timeline cleanup.
-      '';
-    };
-
-    TIMELINE_LIMIT_DAILY = mkOption {
-      type = types.str;
-      default = "10";
-      description = ''
-        Limits for timeline cleanup.
-      '';
-    };
-
-    TIMELINE_LIMIT_WEEKLY = mkOption {
-      type = types.str;
-      default = "0";
-      description = ''
-        Limits for timeline cleanup.
-      '';
-    };
-
-    TIMELINE_LIMIT_MONTHLY = mkOption {
-      type = types.str;
-      default = "10";
-      description = ''
-        Limits for timeline cleanup.
-      '';
-    };
-
-    TIMELINE_LIMIT_QUARTERLY = mkOption {
-      type = types.str;
-      default = "0";
-      description = ''
-        Limits for timeline cleanup.
-      '';
-    };
-
-    TIMELINE_LIMIT_YEARLY = mkOption {
-      type = types.str;
-      default = "10";
-      description = ''
-        Limits for timeline cleanup.
-      '';
-    };
   };
 in
 
