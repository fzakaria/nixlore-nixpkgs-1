From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio-tools: 11076708 -> 13114758
Date: Wed, 02 Apr 2025 22:51:44 +0000
Message-ID: <395617.patch.8c4d43b78aff@nixpkgs.nixlore.dev>
In-Reply-To: <395617@nixpkgs.nixlore.dev>
References: <395617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395617/commits/8c4d43b78aff010f548e2b188bdad007e2c69b7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5030f160f49390e98cf16cf37c1f61f56c15f197)
---
 pkgs/by-name/an/android-studio-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-studio-tools/package.nix b/pkgs/by-name/an/android-studio-tools/package.nix
index 699f7405eb34..0cd30e449e93 100644
--- a/pkgs/by-name/an/android-studio-tools/package.nix
+++ b/pkgs/by-name/an/android-studio-tools/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "android-studio-tools";
-  version = "11076708";
+  version = "13114758";
 
   src = fetchzip {
     # The only difference between the Linux and Mac versions is a single comment at the top of all the scripts
     # Therefore, we will use the Linux version and just patch the comment
-    url = "https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip";
-    hash = "sha256-NjxJzHRT2/zZ9YzzjqaMVxpOELkDneQgc1/y1GUnZow=";
+    url = "https://dl.google.com/android/repository/commandlinetools-linux-13114758_latest.zip";
+    hash = "sha256-dt8nwjL8wyRfBZOedCPYXh7zyeMUeH0gOPpTcpxCegU=";
   };
 
   postPatch =
