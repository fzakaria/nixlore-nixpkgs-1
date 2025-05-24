From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procodile: 1.0.23 -> 1.0.26
Date: Sat, 24 May 2025 14:35:34 +0000
Message-ID: <410547.patch.ace1b4233b46@nixpkgs.nixlore.dev>
In-Reply-To: <410547@nixpkgs.nixlore.dev>
References: <410547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410547/commits/ace1b4233b469bc3eaf27f7a7732472311310a2d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

procodile: remove rec

procodile: remove pname
---
 pkgs/by-name/pr/procodile/Gemfile.lock | 6 +++---
 pkgs/by-name/pr/procodile/gemset.nix   | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/procodile/Gemfile.lock b/pkgs/by-name/pr/procodile/Gemfile.lock
index f53a07d6657c..1efd63725204 100644
--- a/pkgs/by-name/pr/procodile/Gemfile.lock
+++ b/pkgs/by-name/pr/procodile/Gemfile.lock
@@ -1,8 +1,8 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    json (2.2.0)
-    procodile (1.0.23)
+    json (2.12.2)
+    procodile (1.0.26)
       json
 
 PLATFORMS
@@ -12,4 +12,4 @@ DEPENDENCIES
   procodile
 
 BUNDLED WITH
-   2.1.4
+   2.6.6
diff --git a/pkgs/by-name/pr/procodile/gemset.nix b/pkgs/by-name/pr/procodile/gemset.nix
index bfb2a2d6a5bc..015ac84b9a0f 100644
--- a/pkgs/by-name/pr/procodile/gemset.nix
+++ b/pkgs/by-name/pr/procodile/gemset.nix
@@ -4,10 +4,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0sx97bm9by389rbzv8r1f43h06xcz8vwi3h5jv074gvparql7lcx";
+      sha256 = "1x5b8ipv6g0z44wgc45039k04smsyf95h2m5m67mqq35sa5a955s";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.12.2";
   };
   procodile = {
     dependencies = [ "json" ];
@@ -15,9 +15,9 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "025pbr1kah7cgs527n5q56m5agaa2smzac4rpmpk619xg4r1rdhs";
+      sha256 = "1f2xf460p0dd8871dfjm3mx669hiy4fz2n53za0pfrd6mvwx5qkq";
       type = "gem";
     };
-    version = "1.0.23";
+    version = "1.0.26";
   };
 }
