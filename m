From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] microcode-amd-platomav: add johnrtitor as maintainer
Date: Wed, 21 Aug 2024 14:14:25 +0000
Message-ID: <336331.patch.5738a8b16c1d@nixpkgs.nixlore.dev>
In-Reply-To: <336331@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331/commits/5738a8b16c1d45d288b9a36edcfbbc7d97342312
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcode-amd-platomav/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/microcode-amd-platomav/package.nix b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
index 294faf912b5a..3d22ba7c62a5 100644
--- a/pkgs/by-name/mi/microcode-amd-platomav/package.nix
+++ b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
@@ -78,6 +78,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/platomav/CPUMicrocodes";
     license = lib.licenses.unfreeRedistributableFirmware;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ d-brasher ];
+    maintainers = with lib.maintainers; [
+      d-brasher
+      johnrtitor
+    ];
   };
 })
