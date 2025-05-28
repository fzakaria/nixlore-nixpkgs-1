From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] new-lg4ff: add amadejkastelic to maintainers
Date: Wed, 28 May 2025 17:18:58 +0000
Message-ID: <411809.patch.8c5fec751584@nixpkgs.nixlore.dev>
In-Reply-To: <411809@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809/commits/8c5fec751584ce9f5bb3d1ba096be8c724c440bd
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/new-lg4ff/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
index b12e47444d81..4de25e6b7294 100644
--- a/pkgs/os-specific/linux/new-lg4ff/default.nix
+++ b/pkgs/os-specific/linux/new-lg4ff/default.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation rec {
     description = "Experimental Logitech force feedback module for Linux";
     homepage = "https://github.com/berarma/new-lg4ff";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ matthiasbenaets ];
+    maintainers = with lib.maintainers; [
+      amadejkastelic
+      matthiasbenaets
+    ];
     platforms = lib.platforms.linux;
     broken = stdenv.hostPlatform.isAarch64;
   };
