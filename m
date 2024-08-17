From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] _86Box: add matteopacini as darwin maintainer
Date: Sat, 17 Aug 2024 14:34:11 +0000
Message-ID: <335384.patch.a878e02e3775@nixpkgs.nixlore.dev>
In-Reply-To: <335384@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384/commits/a878e02e3775a2cd2e280e1e147cd619b92a933c
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/86box/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
index ad616d957bd0..5633eb64af5a 100644
--- a/pkgs/applications/emulators/86box/default.nix
+++ b/pkgs/applications/emulators/86box/default.nix
@@ -130,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
     license =
       with lib.licenses;
       [ gpl2Only ] ++ lib.optional (unfreeEnableDiscord || unfreeEnableRoms) unfree;
-    maintainers = with lib.maintainers; [ jchw ];
+    maintainers = with lib.maintainers; [
+      jchw
+      matteopacini
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
