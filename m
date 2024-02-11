From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fwupd: mark enableTestRemote as internal
Date: Sun, 11 Feb 2024 20:21:00 +0000
Message-ID: <288133.patch.d1e20d86253a@nixpkgs.nixlore.dev>
In-Reply-To: <288133@nixpkgs.nixlore.dev>
References: <288133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288133/commits/d1e20d86253a7ff58ccb0350b577d1f200ef5045
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/fwupd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 7b6c336bd221..8fdf23cc1bb3 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -86,6 +86,7 @@ in {
       };
 
       enableTestRemote = mkOption {
+        internal = true;
         type = types.bool;
         default = false;
         description = lib.mdDoc ''
