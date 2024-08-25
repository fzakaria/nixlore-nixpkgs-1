From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] facter: 4.6.1 -> 4.8.0
Date: Sun, 25 Aug 2024 10:21:16 +0000
Message-ID: <337220.patch.c575666ce42f@nixpkgs.nixlore.dev>
In-Reply-To: <337220@nixpkgs.nixlore.dev>
References: <337220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337220/commits/c575666ce42f3d5c33608cade1c567b726ec2071
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/puppetlabs/facter/releases/tag/4.8.0
https://github.com/puppetlabs/facter/compare/4.6.1...4.8.0
---
 pkgs/by-name/fa/facter/Gemfile.lock | 8 ++++----
 pkgs/by-name/fa/facter/gemset.nix   | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fa/facter/Gemfile.lock b/pkgs/by-name/fa/facter/Gemfile.lock
index d980285ae0f3..2e80bd9192b4 100644
--- a/pkgs/by-name/fa/facter/Gemfile.lock
+++ b/pkgs/by-name/fa/facter/Gemfile.lock
@@ -1,11 +1,11 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    facter (4.6.1)
+    facter (4.8.0)
       hocon (~> 1.3)
-      thor (>= 1.0.1, < 2.0)
+      thor (>= 1.0.1, < 1.3)
     hocon (1.4.0)
-    thor (1.3.1)
+    thor (1.2.2)
 
 PLATFORMS
   ruby
@@ -14,4 +14,4 @@ DEPENDENCIES
   facter
 
 BUNDLED WITH
-   2.5.6
+   2.5.16
diff --git a/pkgs/by-name/fa/facter/gemset.nix b/pkgs/by-name/fa/facter/gemset.nix
index 6f1cf7a2b8b0..2f70d6047e01 100644
--- a/pkgs/by-name/fa/facter/gemset.nix
+++ b/pkgs/by-name/fa/facter/gemset.nix
@@ -5,10 +5,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0pxpldfcf40dr9khra3sa131ij7gzd97bba2vpw89c785pl736a7";
+      sha256 = "1130mzk90pi0y9fnraqqak7gcfg61dhx92axwnhchbpw09akfl09";
       type = "gem";
     };
-    version = "4.6.1";
+    version = "4.8.0";
   };
   hocon = {
     groups = ["default"];
@@ -25,9 +25,9 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1vq1fjp45az9hfp6fxljhdrkv75cvbab1jfrwcw738pnsiqk8zps";
+      sha256 = "0k7j2wn14h1pl4smibasw0bp66kg626drxb59z7rzflch99cd4rg";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.2.2";
   };
 }
