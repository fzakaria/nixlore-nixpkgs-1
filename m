From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] budgiePlugins.budgie-rotation-lock: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:20 +0000
Message-ID: <298832.patch.ed3c6c3a880a@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/ed3c6c3a880a5819946dbf6d491d801d17750f38
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 56b7c6a87c6c..1569cde0854a 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -163,4 +163,11 @@ in
     ];
     meta.description = "Show recently used items";
   };
+
+  budgie-rotation-lock = mkBudgieExtrasPlugin {
+    pluginName = "rotation-lock";
+    moduleName = "budgie_rotation_lock";
+    isPython = true;
+    meta.description = "Lock or unlock the screen for rotation";
+  };
 }
