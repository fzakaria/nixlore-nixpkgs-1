From: "refaelsh" <refaelsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins: resolve github repository redirects
Date: Wed, 28 Aug 2024 19:40:45 +0000
Message-ID: <338009.patch.b2cbdde2c5c7@nixpkgs.nixlore.dev>
In-Reply-To: <338009@nixpkgs.nixlore.dev>
References: <338009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338009/commits/b2cbdde2c5c73810b88a354ccdac9a4bab137736
X-GitHub-Login: refaelsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/deprecated.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index c637246c92ad..168ca29d90dd 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -7,16 +7,12 @@
         "date": "2021-12-21",
         "new": "cmp-tmux"
     },
-    "taskwarrior": {
-        "date": "2024-08-13",
-        "new": "taskwarrior3 or taskwarrior2"
-    },
     "fern-vim": {
         "date": "2024-05-28",
         "new": "vim-fern"
     },
     "gina-vim": {
-        "date": "2024-08-05",
+        "date": "2024-08-28",
         "new": "vim-gina"
     },
     "gist-vim": {
@@ -63,8 +59,12 @@
         "date": "2024-05-12",
         "new": "vim-suda"
     },
+    "taskwarrior": {
+        "date": "2024-08-13",
+        "new": "taskwarrior3 or taskwarrior2"
+    },
     "vim-fsharp": {
-        "date": "2024-08-05",
+        "date": "2024-08-28",
         "new": "zarchive-vim-fsharp"
     },
     "vim-jade": {
