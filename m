From: "Will Lucas" <mevatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.plugins: update
Date: Thu, 25 Apr 2024 01:47:24 +0000
Message-ID: <306677.patch.3fd37311006c@nixpkgs.nixlore.dev>
In-Reply-To: <306677@nixpkgs.nixlore.dev>
References: <306677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306677/commits/3fd37311006c11abeb41da7bf6141dd3692feaae
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 56 +++++++++++++------
 1 file changed, 40 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 48b9fed7f85a..39a0a360009b 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -434,17 +434,17 @@
         "webstorm"
       ],
       "builds": {
-        "233.13135.1068": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.15989.206": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17011.166": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.1": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.13": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.14": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.15": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.19": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.21": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.24": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip",
-        "241.17890.8": "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip"
+        "233.13135.1068": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.15989.206": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17011.166": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.1": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.13": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.14": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.15": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.19": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.21": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.24": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip",
+        "241.17890.8": "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip"
       },
       "name": "github-copilot"
     },
@@ -479,6 +479,29 @@
       },
       "name": "netbeans-6-5-keymap"
     },
+    "21060": {
+      "compatible": [
+        "clion",
+        "goland",
+        "idea-ultimate",
+        "phpstorm",
+        "pycharm-professional",
+        "rider",
+        "ruby-mine",
+        "webstorm"
+      ],
+      "builds": {
+        "241.17011.166": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.1": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.13": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.14": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.15": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.19": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.21": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip",
+        "241.17890.8": "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip"
+      },
+      "name": "nx-console"
+    },
     "22407": {
       "compatible": [
         "clion",
@@ -486,9 +509,9 @@
         "rust-rover"
       ],
       "builds": {
-        "241.15989.206": "https://plugins.jetbrains.com/files/22407/542571/intellij-rust-241.25989.199.zip",
-        "241.17890.1": "https://plugins.jetbrains.com/files/22407/542571/intellij-rust-241.25989.199.zip",
-        "241.17890.19": "https://plugins.jetbrains.com/files/22407/542571/intellij-rust-241.25989.199.zip"
+        "241.15989.206": "https://plugins.jetbrains.com/files/22407/555351/intellij-rust-241.27011.169.zip",
+        "241.17890.1": "https://plugins.jetbrains.com/files/22407/555351/intellij-rust-241.27011.169.zip",
+        "241.17890.19": "https://plugins.jetbrains.com/files/22407/555351/intellij-rust-241.27011.169.zip"
       },
       "name": "rust"
     }
@@ -504,9 +527,10 @@
     "https://plugins.jetbrains.com/files/13017/508253/keymap-visualStudio-241.14494.150.zip": "sha256-tNgt0vIkdCB/LcaSj58mT6cNlw4lytRo0cZSt7sIERU=",
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
     "https://plugins.jetbrains.com/files/164/546759/IdeaVim-2.12.0-signed.zip": "sha256-6ibo1vdwO4olQTCWpWAefT3QCwgtzTo1ojilDes8Rvg=",
-    "https://plugins.jetbrains.com/files/17718/551329/github-copilot-intellij-1.5.6.5692.zip": "sha256-p2xY8eN3tOvlXhuZm4R7zl67lnKbaJwKwPZSolDTaX0=",
+    "https://plugins.jetbrains.com/files/17718/556037/github-copilot-intellij-1.5.8.5775.zip": "sha256-FGSOBtSpOqF9dDl/z1QPKwjByEMwYswyHtK7LFlraHg=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
-    "https://plugins.jetbrains.com/files/22407/542571/intellij-rust-241.25989.199.zip": "sha256-ACeMU2llicj8VHBJJSAk2SIQaZrD2ykmY0b3VDiedV4=",
+    "https://plugins.jetbrains.com/files/21060/546274/nx-console-1.25.0.zip": "sha256-jzIzdxTJ7BpA7otBWU28yer+rv8rroZJgNr715ERDNY=",
+    "https://plugins.jetbrains.com/files/22407/555351/intellij-rust-241.27011.169.zip": "sha256-7rbYfO5CUvsW3HXWmEadreKbhJhX6joX15miODb2N+4=",
     "https://plugins.jetbrains.com/files/631/552809/python-241.17890.1.zip": "sha256-ASnW9SteKd88h2tAuZSHjnK+NMV7lm/3MN1tMqRvtmg=",
     "https://plugins.jetbrains.com/files/6981/547306/ini-241.17011.124.zip": "sha256-6EU2ExUMvXG2pJ77ZgZIsPC6gWX8MTZB0rRttYNRfX4=",
     "https://plugins.jetbrains.com/files/6981/552764/ini-241.17890.13.zip": "sha256-7JQpKNttNfTvzfZ2Qj42FZAtSqx6GjWHhT0WRecK3tc=",
