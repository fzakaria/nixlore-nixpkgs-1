From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] bashly: 1.2.6 -> 1.2.10
Date: Mon, 24 Mar 2025 14:26:18 +0000
Message-ID: <392722.patch.6d19b6fbdace@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/6d19b6fbdace9db0b3b98ff74703a623ea9f59d5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fdf70192daf32891e22f19e5e3a463ef6f1d41b)
---
 pkgs/by-name/ba/bashly/Gemfile.lock | 36 +++++++++----------
 pkgs/by-name/ba/bashly/gemset.nix   | 54 +++++++++--------------------
 2 files changed, 32 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/ba/bashly/Gemfile.lock b/pkgs/by-name/ba/bashly/Gemfile.lock
index c3f08f1947ce..35f47550c99e 100644
--- a/pkgs/by-name/ba/bashly/Gemfile.lock
+++ b/pkgs/by-name/ba/bashly/Gemfile.lock
@@ -1,21 +1,20 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    bashly (1.2.6)
+    bashly (1.2.10)
       colsole (>= 0.8.1, < 2)
-      completely (~> 0.6.1)
+      completely (>= 0.6.1, < 0.8)
       filewatcher (~> 2.0)
-      gtx (~> 0.1)
+      gtx (~> 0.1.1)
       logger (>= 1, < 3)
-      lp (~> 0.2)
-      mister_bin (~> 0.7)
+      lp (~> 0.2.0)
+      mister_bin (~> 0.8.1)
       ostruct (>= 0, < 2)
-      psych (>= 3.3.2, < 7)
-      requires (~> 1.1.0)
-      tty-markdown (~> 0.7)
-    cgi (0.4.1)
+      requires (~> 1.1)
+      tty-markdown (~> 0.7.2)
+    cgi (0.4.2)
     colsole (1.0.0)
-    completely (0.6.3)
+    completely (0.7.0)
       colsole (>= 0.8.1, < 2)
       mister_bin (~> 0.7)
     docopt_ng (0.7.1)
@@ -25,23 +24,20 @@ GEM
       module_methods (~> 0.1.0)
     gtx (0.1.1)
       erb (~> 4.0)
-    kramdown (2.4.0)
-      rexml
-    logger (1.6.1)
+    kramdown (2.5.1)
+      rexml (>= 3.3.9)
+    logger (1.6.6)
     lp (0.2.1)
-    mister_bin (0.7.6)
+    mister_bin (0.8.1)
       colsole (>= 0.8.1, < 2)
       docopt_ng (~> 0.7, >= 0.7.1)
     module_methods (0.1.0)
     ostruct (0.6.1)
     pastel (0.8.0)
       tty-color (~> 0.5)
-    psych (5.2.0)
-      stringio
     requires (1.1.0)
-    rexml (3.3.9)
-    rouge (4.5.0)
-    stringio (3.1.2)
+    rexml (3.4.1)
+    rouge (4.5.1)
     strings (0.2.1)
       strings-ansi (~> 0.2)
       unicode-display_width (>= 1.5, < 3.0)
@@ -66,4 +62,4 @@ DEPENDENCIES
   bashly
 
 BUNDLED WITH
-   2.5.16
+   2.6.2
diff --git a/pkgs/by-name/ba/bashly/gemset.nix b/pkgs/by-name/ba/bashly/gemset.nix
index 0bfcd463529f..f295e3b5d434 100644
--- a/pkgs/by-name/ba/bashly/gemset.nix
+++ b/pkgs/by-name/ba/bashly/gemset.nix
@@ -9,7 +9,6 @@
       "lp"
       "mister_bin"
       "ostruct"
-      "psych"
       "requires"
       "tty-markdown"
     ];
@@ -17,20 +16,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dzyqwf43i92jq5j66j31qvsbfcpd6zk74ssqz14kj51wn2d8vw3";
+      sha256 = "1dzvgrk5vqncvwi1dn7kk5gzfjcr58jmqb6cyqcspwj6mr6zp7sw";
       type = "gem";
     };
-    version = "1.2.6";
+    version = "1.2.10";
   };
   cgi = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c5494n3n6l51n1w1vc118zckbqdzk7r6b656hswg72w0bif2ja3";
+      sha256 = "1rj7agrnd1a4282vg13qkpwky0379svdb2z2lc0wl8588q6ikjx3";
       type = "gem";
     };
-    version = "0.4.1";
+    version = "0.4.2";
   };
   colsole = {
     groups = [ "default" ];
@@ -51,10 +50,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ci8iza647hvc4f1cmf9mpsm3i78ysf6g6213wkyrr5jk296hjjb";
+      sha256 = "1j3kpgmcvvs257m2zqhc3jlyrflhphcmy19lwgamv9p6xg100ak1";
       type = "gem";
     };
-    version = "0.6.3";
+    version = "0.7.0";
   };
   docopt_ng = {
     groups = [ "default" ];
@@ -105,20 +104,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
+      sha256 = "131nwypz8b4pq1hxs6gsz3k00i9b75y3cgpkq57vxknkv6mvdfw7";
       type = "gem";
     };
-    version = "2.4.0";
+    version = "2.5.1";
   };
   logger = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
+      sha256 = "05s008w9vy7is3njblmavrbdzyrwwc1fsziffdr58w9pwqj8sqfx";
       type = "gem";
     };
-    version = "1.6.1";
+    version = "1.6.6";
   };
   lp = {
     groups = [ "default" ];
@@ -139,10 +138,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xx8cxvzcn47zsnshcllf477x4rbssrchvp76929qnsg5k9q7fas";
+      sha256 = "1zz3vpy6xrgzln2dpxgcnrq1bpzz0syl60whqc9zf8j29mayw1fy";
       type = "gem";
     };
-    version = "0.7.6";
+    version = "0.8.1";
   };
   module_methods = {
     groups = [ "default" ];
@@ -175,17 +174,6 @@
     };
     version = "0.8.0";
   };
-  psych = {
-    dependencies = [ "stringio" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wq567f615x1ilgaqlh4yzf322f96rgn45xw4nm4vwfaddszw0v6";
-      type = "gem";
-    };
-    version = "5.2.0";
-  };
   requires = {
     groups = [ "default" ];
     platforms = [ ];
@@ -201,30 +189,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
       type = "gem";
     };
-    version = "3.3.9";
+    version = "3.4.1";
   };
   rouge = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dllqyxlxsmsy4xdpgwbn6w9w6qsha9ay6cl5kq06jgw63k5dp10";
-      type = "gem";
-    };
-    version = "4.5.0";
-  };
-  stringio = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cd1kdrf62p2ya3ia4rz49d5012bqinvqjmcgkakknswz0l1hkr0";
+      sha256 = "1pchwrkr0994v7mh054lcp0na3bk3mj2sk0dc33bn6bhxrnirj1a";
       type = "gem";
     };
-    version = "3.1.2";
+    version = "4.5.1";
   };
   strings = {
     dependencies = [
