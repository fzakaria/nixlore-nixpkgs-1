From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] budgiePlugins.budgie-kangaroo: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:15 +0000
Message-ID: <298832.patch.5f9c75ca117b@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/5f9c75ca117b888bfe5b4808778f862eb2217c54
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 71f705ec331c..69f211b688ee 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -109,4 +109,11 @@ in
     '';
     meta.description = "Set hotcorner actions";
   };
+
+  budgie-kangaroo = mkBudgieExtrasPlugin {
+    pluginName = "kangaroo";
+    moduleName = "budgie_kangaroo";
+    isPython = true;
+    meta.description = "Quick directory-browser applet";
+  };
 }
