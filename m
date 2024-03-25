From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] budgiePlugins.budgie-takeabreak: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:22 +0000
Message-ID: <298832.patch.0ea9265d66d6@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/0ea9265d66d6b9f117200ecc1f726723fe07fe66
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 79b91a85cd4f..3de21449a251 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -182,4 +182,11 @@ in
     ];
     meta.description = "Desktop time & date";
   };
+
+  budgie-takeabreak = mkBudgieExtrasPlugin {
+    pluginName = "takeabreak";
+    moduleName = "budgie_takeabreak";
+    isPython = true;
+    meta.description = "Take regular breaks from working";
+  };
 }
