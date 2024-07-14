From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vimPlugins: resolve github repository redirects
Date: Sun, 14 Jul 2024 11:17:01 +0000
Message-ID: <327083.patch.1ffc08ea9a0b@nixpkgs.nixlore.dev>
In-Reply-To: <327083@nixpkgs.nixlore.dev>
References: <327083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327083/commits/1ffc08ea9a0b479327fe8a999377b496258f2e06
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 60a28dd327db..11fb22d6e1b2 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -12,7 +12,7 @@
         "new": "vim-fern"
     },
     "gina-vim": {
-        "date": "2024-07-03",
+        "date": "2024-07-14",
         "new": "vim-gina"
     },
     "gist-vim": {
@@ -60,7 +60,7 @@
         "new": "vim-suda"
     },
     "vim-fsharp": {
-        "date": "2024-07-03",
+        "date": "2024-07-14",
         "new": "zarchive-vim-fsharp"
     },
     "vim-jade": {
