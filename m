From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] budgiePlugins.budgie-workspace-stopwatch: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:27 +0000
Message-ID: <298832.patch.fc56822a486e@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/fc56822a486e76150d15fc3acd4ee760df17d5fb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index 6c0fd325d98e..12412ec2653b 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -247,4 +247,12 @@ in
     '';
     meta.description = "Place a window in a predefined layout";
   };
+
+  budgie-workspace-stopwatch = mkBudgieExtrasPlugin {
+    pluginName = "workspace-stopwatch";
+    mesonOptionName = "workspacestopwatch";
+    moduleName = "budgie-workspacestopwatch";
+    isPython = true;
+    meta.description = "Keep track on spent time per workspace";
+  };
 }
