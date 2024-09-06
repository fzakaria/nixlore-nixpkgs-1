From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Fix qt6 error
Date: Fri, 06 Sep 2024 22:01:23 +0000
Message-ID: <340201.patch.0fa6752a978d@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/0fa6752a978df3ff04152cf4b202c3a5082321dc
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/qt6/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index 3d88909bd3c4..1092be5d6a93 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -13,7 +13,6 @@
   fmt,
   meson,
   emilua,
-  qt,
   qtdeclarative,
   qtbase,
   qttools,
