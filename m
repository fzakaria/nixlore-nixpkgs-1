From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/37] yaziPlugins.rsync: update from 0-unstable-2025-04-24 to 0-unstable-2025-06-07
Date: Fri, 13 Jun 2025 07:10:21 +0000
Message-ID: <416358.patch.f821dc97e3de@nixpkgs.nixlore.dev>
In-Reply-To: <416358@nixpkgs.nixlore.dev>
References: <416358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416358/commits/f821dc97e3de49fd61ca5fbbad55fe11305c4ca1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
(cherry picked from commit 23aefe4694ef2aa0902a6c7e8407b51c6e4f1224)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ya/yazi/plugins/rsync/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
index 33a824ca6f05..a1267a3c15bf 100644
--- a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
@@ -5,12 +5,12 @@
 }:
 mkYaziPlugin {
   pname = "rsync.yazi";
-  version = "0-unstable-2025-04-24";
+  version = "0-unstable-2025-06-07";
   src = fetchFromGitHub {
     owner = "GianniBYoung";
     repo = "rsync.yazi";
-    rev = "ed7b7f9de971ecd8376d7ccb7a6d0d6f979c1dcb";
-    hash = "sha256-xAhkDTNi0MjHqESKk8j60WABYvaF7NElO2W/rsL2w2Y=";
+    rev = "782481e58316f4b422f5c259f07c63b940555246";
+    hash = "sha256-ZrvaJl3nf/CGavvk1QEyOMUbfKQ/JYSmZguvbXIIw9M=";
   };
 
   meta = {
