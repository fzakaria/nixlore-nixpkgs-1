From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] folder-color-switcher: 1.7.2 -> 1.7.3
Date: Sat, 12 Dec 2026 15:42:01 +0000
Message-ID: <601406.patch.bd0f491dde9b@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/bd0f491dde9b2cc86a6789090df1aaa2c97358f0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/folder-color-switcher/compare/7cd1a730c8c5df4a901eb2e4549d4e35c5e04b7d...22cbc6745fe2ade342475d7a0c29a75c7760e8ef
---
 pkgs/by-name/fo/folder-color-switcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folder-color-switcher/package.nix b/pkgs/by-name/fo/folder-color-switcher/package.nix
index 4c35125ca1fe..b6d8e695f31f 100644
--- a/pkgs/by-name/fo/folder-color-switcher/package.nix
+++ b/pkgs/by-name/fo/folder-color-switcher/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "folder-color-switcher";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "folder-color-switcher";
     # They don't really do tags, this is just a named commit.
-    rev = "7cd1a730c8c5df4a901eb2e4549d4e35c5e04b7d";
-    hash = "sha256-oybIWSbp/7VZVJFrHMoDg5IPTMrY383xy0HKilp7q2o=";
+    rev = "22cbc6745fe2ade342475d7a0c29a75c7760e8ef";
+    hash = "sha256-BZL2WtR9yXa9hBKWGOWZVc1s2qDmlQQuvGjBfLyGNYU=";
   };
 
   nativeBuildInputs = [
