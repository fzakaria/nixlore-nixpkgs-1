From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] budgiePlugins.budgie-countdown: init at 1.8.0
Date: Mon, 25 Mar 2024 03:48:11 +0000
Message-ID: <298832.patch.73d688acc476@nixpkgs.nixlore.dev>
In-Reply-To: <298832@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832/commits/73d688acc47655342fff4e97edd85178eccfd5b3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/desktops/budgie/plugins/budgie-extras/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
index eb847f8ffa73..d75145acfeac 100644
--- a/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
+++ b/pkgs/desktops/budgie/plugins/budgie-extras/default.nix
@@ -65,4 +65,11 @@ in
     ];
     meta.description = "Multi-clock applet to show the time across multiple timezones";
   };
+
+  budgie-countdown = mkBudgieExtrasPlugin {
+    pluginName = "countdown";
+    moduleName = "budgie-countdown";
+    isPython = true;
+    meta.description = "Count down applet with options";
+  };
 }
