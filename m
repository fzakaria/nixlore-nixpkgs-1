From: "Bernardo Meurer Costa" <bemeurer@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPlugins: resolve github repository redirects
Date: Thu, 16 May 2024 15:25:34 +0000
Message-ID: <312245.patch.86e4a0f6efc8@nixpkgs.nixlore.dev>
In-Reply-To: <312245@nixpkgs.nixlore.dev>
References: <312245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312245/commits/86e4a0f6efc8bdf2e51d0ea2cc1ea61e93095c96
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 3fb71c316c45..7517860ac9b8 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -8,11 +8,11 @@
         "new": "cmp-tmux"
     },
     "fern-vim": {
-        "date": "2024-05-12",
+        "date": "2024-05-16",
         "new": "vim-fern"
     },
     "gina-vim": {
-        "date": "2024-05-12",
+        "date": "2024-05-16",
         "new": "vim-gina"
     },
     "gist-vim": {
@@ -60,7 +60,7 @@
         "new": "vim-suda"
     },
     "vim-fsharp": {
-        "date": "2024-05-12",
+        "date": "2024-05-16",
         "new": "zarchive-vim-fsharp"
     },
     "vim-jade": {
