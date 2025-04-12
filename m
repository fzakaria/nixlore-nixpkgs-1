From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] yaziPlugins.bypass: 0-unstable-2025-02-16 -> 0-unstable-2025-04-09
Date: Sat, 12 Apr 2025 00:17:39 +0000
Message-ID: <398038.patch.ec023f3c8ee7@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/ec023f3c8ee7d9006de18ca09d4705133dff1011
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/bypass/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/bypass/default.nix b/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
index e04999b8262c..244ca57fcaed 100644
--- a/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "bypass.yazi";
-  version = "0-unstable-2025-02-16";
+  version = "0-unstable-2025-04-09";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "bypass.yazi";
-    rev = "ecb1f7f6fd305ff4ffff548fa955595af6b26e60";
-    hash = "sha256-XXp4XflrVrs8FrUCRUbSxWZTSGPrIGrpqvB1pARerKQ=";
+    rev = "2ab6d84e8165985dd4d63ef0098e3a30feb3a41a";
+    hash = "sha256-6LiBUvHmN8q/ao1+QhCg75ypuf1i6MyRQiU16Lb8pEs=";
   };
 
   meta = {
