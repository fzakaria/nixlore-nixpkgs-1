From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jetbrains: formatting
Date: Sun, 01 Jun 2025 16:06:24 +0000
Message-ID: <412971.patch.b7f8a68fde0d@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971/commits/b7f8a68fde0da4cbe2729fb62282fb7bd1b27d56
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/bin/versions.json         | 3 ++-
 pkgs/applications/editors/jetbrains/plugins/update_plugins.py | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index c9cbfa6ac7eb..c67e00fb22f5 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -555,4 +555,5 @@
       "build_number": "243.22562.371"
     }
   }
-}
\ No newline at end of file
+}
+
diff --git a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
index 39803933e9bf..a13cd20cce21 100755
--- a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
+++ b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
@@ -172,8 +172,8 @@ def make_plugin_files(plugin_infos: dict, ide_versions: dict, quiet: bool, extra
             "name": names[pid]
         }
         relevant_builds = [
-            builds for ide, builds 
-            in ide_versions.items() 
+            builds for ide, builds
+            in ide_versions.items()
             if (
                 ide in plugin_versions["compatible"]
                 # TODO: Remove this once we removed pycharm-community
