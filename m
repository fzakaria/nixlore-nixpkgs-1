From: "nvimtor" <gitfromvitor@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: resolve github repository redirects
Date: Sat, 07 Sep 2024 19:37:57 +0000
Message-ID: <340363.patch.822ade7e1b66@nixpkgs.nixlore.dev>
In-Reply-To: <340363@nixpkgs.nixlore.dev>
References: <340363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340363/commits/822ade7e1b667686a45f29eb0e346558b6b7f77d
X-GitHub-Login: nvimtor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/deprecated.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index c637246c92ad..14274a35aacf 100644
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
+        "date": "2024-09-07",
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
+        "date": "2024-09-07",
         "new": "zarchive-vim-fsharp"
     },
     "vim-jade": {
