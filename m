From: "Agustin Catellani" <agustin.catellani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceedling: 1.0.0 -> 1.0.1
Date: Wed, 12 Mar 2025 18:49:55 +0000
Message-ID: <389312.patch.3e21bff586c9@nixpkgs.nixlore.dev>
In-Reply-To: <389312@nixpkgs.nixlore.dev>
References: <389312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389312/commits/3e21bff586c9ec097fffb05e2bf2279d8427cae8
X-GitHub-Login: holaguz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ceedling/Gemfile.lock | 4 ++--
 pkgs/development/tools/ceedling/gemset.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ceedling/Gemfile.lock b/pkgs/development/tools/ceedling/Gemfile.lock
index 8bfdb142d5bc..e7a6b7c7082c 100644
--- a/pkgs/development/tools/ceedling/Gemfile.lock
+++ b/pkgs/development/tools/ceedling/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    ceedling (1.0.0)
+    ceedling (1.0.1)
       constructor (~> 2)
       deep_merge (~> 1.2)
       diy (~> 1.1)
@@ -26,4 +26,4 @@ DEPENDENCIES
   ceedling
 
 BUNDLED WITH
-   2.5.22
+   2.5.9
diff --git a/pkgs/development/tools/ceedling/gemset.nix b/pkgs/development/tools/ceedling/gemset.nix
index e1fc919025ba..6c5566eb12e7 100644
--- a/pkgs/development/tools/ceedling/gemset.nix
+++ b/pkgs/development/tools/ceedling/gemset.nix
@@ -12,10 +12,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1c6f8gypc86rc7ww3c2lcqy0z08ksdzjdw0zkdd9whairx6flhvl";
+      sha256 = "05iacl7p408b4p47khhvpp9hf00smb70x1qj8xmw50mdq2vng6gn";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.0.1";
   };
   constructor = {
     groups = [ "default" ];
