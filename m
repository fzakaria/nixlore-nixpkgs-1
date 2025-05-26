From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maid: update all gems
Date: Mon, 26 May 2025 15:10:22 +0000
Message-ID: <411140.patch.ac52796e8b16@nixpkgs.nixlore.dev>
In-Reply-To: <411140@nixpkgs.nixlore.dev>
References: <411140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411140/commits/ac52796e8b16a3a401005baf51aab3778358990e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maid/Gemfile.lock | 18 +++++++++---------
 pkgs/by-name/ma/maid/gemset.nix   | 28 ++++++++++++++--------------
 pkgs/by-name/ma/maid/package.nix  |  4 ++--
 3 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ma/maid/Gemfile.lock b/pkgs/by-name/ma/maid/Gemfile.lock
index edf10273db01..3b706c80212c 100644
--- a/pkgs/by-name/ma/maid/Gemfile.lock
+++ b/pkgs/by-name/ma/maid/Gemfile.lock
@@ -2,25 +2,25 @@ GEM
   remote: https://rubygems.org/
   specs:
     base64 (0.2.0)
-    concurrent-ruby (1.3.4)
-    csv (3.3.0)
+    concurrent-ruby (1.3.5)
+    csv (3.3.4)
     deprecated (3.0.1)
     dimensions (1.3.0)
     escape (0.0.4)
     et-orbi (1.2.11)
       tzinfo
     exifr (1.3.10)
-    ffi (1.17.0)
+    ffi (1.17.2)
     fugit (1.11.1)
       et-orbi (~> 1, >= 1.2.11)
       raabro (~> 1.4)
-    geocoder (1.8.3)
+    geocoder (1.8.5)
       base64 (>= 0.1.0)
       csv (>= 3.0.0)
     listen (3.8.0)
       rb-fsevent (~> 0.10, >= 0.10.3)
       rb-inotify (~> 0.9, >= 0.9.10)
-    logger (1.6.1)
+    logger (1.7.0)
     maid (0.10.0)
       deprecated (~> 3.0.0)
       dimensions (>= 1.0.0, < 2.0)
@@ -33,10 +33,10 @@ GEM
       rufus-scheduler (~> 3.8.2)
       thor (~> 1.2.1)
       xdg (~> 2.2.3)
-    mime-types (3.6.0)
+    mime-types (3.7.0)
       logger
-      mime-types-data (~> 3.2015)
-    mime-types-data (3.2024.1001)
+      mime-types-data (~> 3.2025, >= 3.2025.0507)
+    mime-types-data (3.2025.0520)
     raabro (1.4.0)
     rake (13.2.1)
     rb-fsevent (0.11.2)
@@ -58,4 +58,4 @@ DEPENDENCIES
   rake
 
 BUNDLED WITH
-   2.5.11
+   2.6.6
diff --git a/pkgs/by-name/ma/maid/gemset.nix b/pkgs/by-name/ma/maid/gemset.nix
index 62c2862636f9..d7618cccc983 100644
--- a/pkgs/by-name/ma/maid/gemset.nix
+++ b/pkgs/by-name/ma/maid/gemset.nix
@@ -14,20 +14,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
+      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
       type = "gem";
     };
-    version = "1.3.4";
+    version = "1.3.5";
   };
   csv = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zfn40dvgjk1xv1z8l11hr9jfg3jncwsc9yhzsz4l4rivkpivg8b";
+      sha256 = "1kfqg0m6vqs6c67296f10cr07im5mffj90k2b5dsm51liidcsvp9";
       type = "gem";
     };
-    version = "3.3.0";
+    version = "3.3.4";
   };
   deprecated = {
     groups = [ "default" ];
@@ -85,10 +85,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07139870npj59jnl8vmk39ja3gdk3fb5z9vc0lf32y2h891hwqsi";
+      sha256 = "19kdyjg3kv7x0ad4xsd4swy5izsbb1vl1rpb6qqcqisr5s23awi9";
       type = "gem";
     };
-    version = "1.17.0";
+    version = "1.17.2";
   };
   fugit = {
     dependencies = [
@@ -113,10 +113,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cvzz9i5s5dngrw6101bc6kn25c4f2jsb6pnq5yb842scjh6848n";
+      sha256 = "1gzn754d1b614svgrxfjcxjvf5ghrpcmsadndls9mzd4wmg4zx6a";
       type = "gem";
     };
-    version = "1.8.3";
+    version = "1.8.5";
   };
   listen = {
     dependencies = [
@@ -137,10 +137,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
+      sha256 = "00q2zznygpbls8asz5knjvvj2brr3ghmqxgr83xnrdj4rk3xwvhr";
       type = "gem";
     };
-    version = "1.6.1";
+    version = "1.7.0";
   };
   maid = {
     dependencies = [
@@ -174,20 +174,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0r34mc3n7sxsbm9mzyzy8m3dvq7pwbryyc8m452axkj0g2axnwbg";
+      sha256 = "0mjyxl7c0xzyqdqa8r45hqg7jcw2prp3hkp39mdf223g4hfgdsyw";
       type = "gem";
     };
-    version = "3.6.0";
+    version = "3.7.0";
   };
   mime-types-data = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06dbn0j13jwdrmlvrjd50mxqrjlkh3lvxp0afh4glyzbliqvqpsd";
+      sha256 = "042zxrr8xm9nijn7jp0qnrwns32sv5m814ifkbpil8a3kv47ixci";
       type = "gem";
     };
-    version = "3.2024.1001";
+    version = "3.2025.0520";
   };
   raabro = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/ma/maid/package.nix b/pkgs/by-name/ma/maid/package.nix
index 7196ebc9514b..f4b0ce2d3e2d 100644
--- a/pkgs/by-name/ma/maid/package.nix
+++ b/pkgs/by-name/ma/maid/package.nix
@@ -5,12 +5,12 @@
   lib,
 }:
 
-bundlerApp {
+bundlerApp rec {
   pname = "maid";
   gemdir = ./.;
   exes = [ "maid" ];
 
-  passthru.updateScript = bundlerUpdateScript "maid";
+  passthru.updateScript = bundlerUpdateScript pname;
 
   passthru.tests.run = callPackage ./test.nix { };
 
