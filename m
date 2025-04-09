From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpm: 1.15.1 -> 1.16.0
Date: Wed, 09 Apr 2025 19:19:07 +0000
Message-ID: <397449.patch.70097f7c6635@nixpkgs.nixlore.dev>
In-Reply-To: <397449@nixpkgs.nixlore.dev>
References: <397449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397449/commits/70097f7c6635c82a1493b278c60d678bb6654080
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/fpm/Gemfile.lock | 14 ++++++-------
 pkgs/tools/package-management/fpm/gemset.nix  | 20 +++++++++----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/package-management/fpm/Gemfile.lock b/pkgs/tools/package-management/fpm/Gemfile.lock
index 61c6a233e157..ab4520e7bdd8 100644
--- a/pkgs/tools/package-management/fpm/Gemfile.lock
+++ b/pkgs/tools/package-management/fpm/Gemfile.lock
@@ -2,15 +2,15 @@ GEM
   remote: https://rubygems.org/
   specs:
     arr-pm (0.0.12)
-    backports (3.24.1)
+    backports (3.25.1)
     cabin (0.9.0)
-    clamp (1.0.1)
-    dotenv (2.8.1)
-    fpm (1.15.1)
+    clamp (1.3.2)
+    dotenv (3.1.7)
+    fpm (1.16.0)
       arr-pm (~> 0.0.11)
       backports (>= 2.6.2)
       cabin (>= 0.6.0)
-      clamp (~> 1.0.0)
+      clamp (>= 1.0.0)
       pleaserun (~> 0.0.29)
       rexml
       stud
@@ -23,7 +23,7 @@ GEM
       insist
       mustache (= 0.99.8)
       stud
-    rexml (3.2.6)
+    rexml (3.4.1)
     stud (0.0.23)
 
 PLATFORMS
@@ -33,4 +33,4 @@ DEPENDENCIES
   fpm
 
 BUNDLED WITH
-   2.5.3
+   2.6.2
diff --git a/pkgs/tools/package-management/fpm/gemset.nix b/pkgs/tools/package-management/fpm/gemset.nix
index 098acbd2ae49..877c7eafe1b5 100644
--- a/pkgs/tools/package-management/fpm/gemset.nix
+++ b/pkgs/tools/package-management/fpm/gemset.nix
@@ -14,10 +14,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f3zcy0q88rw3clk0r7bai7sp4r253lndf0qmdgczq1ykbm219w3";
+      sha256 = "1n2awv56zgizrzvjn2snv98dpnwx78pfs090y4ycdfadnjfvr7s3";
       type = "gem";
     };
-    version = "3.24.1";
+    version = "3.25.1";
   };
   cabin = {
     groups = [ "default" ];
@@ -34,20 +34,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jb6l4scp69xifhicb5sffdixqkw8wgkk9k2q57kh2y36x1px9az";
+      sha256 = "08m0syh06bhx8dqn560ivjg96l5cs5s3l9jh2szsnlcdcyl9jsjg";
       type = "gem";
     };
-    version = "1.0.1";
+    version = "1.3.2";
   };
   dotenv = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n0pi8x8ql5h1mijvm8lgn6bhq4xjb5a500p5r1krq4s6j9lg565";
+      sha256 = "1wrw6fm0s38cd6h55w79bkvjhcj2zfkargjpws4kilkmhr3xyw66";
       type = "gem";
     };
-    version = "2.8.1";
+    version = "3.1.7";
   };
   fpm = {
     dependencies = [
@@ -63,10 +63,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1grd0lb0mw1jvw6l8zqgh49m9gg2jxn98rifq2spzacwm11g7yqz";
+      sha256 = "1pxmglms9cz11dn72zz31hq2s2ndjkhj3qzjiqxrvpzv7ihzxsnr";
       type = "gem";
     };
-    version = "1.15.1";
+    version = "1.16.0";
   };
   insist = {
     groups = [ "default" ];
@@ -111,10 +111,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
       type = "gem";
     };
-    version = "3.2.6";
+    version = "3.4.1";
   };
   stud = {
     groups = [ "default" ];
