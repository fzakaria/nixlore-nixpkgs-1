From: "BirdeeHub" <robindbor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim ruby_provider: 0.9.0 -> 0.10.0
Date: Sun, 04 Aug 2024 14:36:40 +0000
Message-ID: <332256.patch.dcbf4cef3db2@nixpkgs.nixlore.dev>
In-Reply-To: <332256@nixpkgs.nixlore.dev>
References: <332256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332256/commits/dcbf4cef3db2e3f7bc2812f67df38d4cacb74387
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/ruby_provider/Gemfile.lock             | 6 +++---
 pkgs/applications/editors/neovim/ruby_provider/gemset.nix | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock b/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock
index 9a8aaeeb56c4..dc0140032066 100644
--- a/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock
+++ b/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock
@@ -1,9 +1,9 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    msgpack (1.5.1)
+    msgpack (1.7.2)
     multi_json (1.15.0)
-    neovim (0.9.0)
+    neovim (0.10.0)
       msgpack (~> 1.1)
       multi_json (~> 1.0)
 
@@ -14,4 +14,4 @@ DEPENDENCIES
   neovim
 
 BUNDLED WITH
-   2.1.4
+   2.3.27
diff --git a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix b/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
index 1a4f517412fe..e2df8d535c47 100644
--- a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
+++ b/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
@@ -4,10 +4,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "sha256-fPWiGi0w4OFlMZOIf3gd21jyeYhg5t/VdLz7kK9fD8Q=";
+      sha256 = "1a5adcb7bwan09mqhj3wi9ib52hmdzmqg7q08pggn3adibyn5asr";
       type = "gem";
     };
-    version = "1.5.1";
+    version = "1.7.2";
   };
   multi_json = {
     groups = ["default"];
@@ -25,9 +25,9 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "sha256-hRI43XGHGeqxMvpFjp0o79GGReiLXTkhwh5LYq6AQL4=";
+      sha256 = "0gl34rriwwmj6p1s6ms0b311wmqaqiyc510svq31283jk0kp0qcd";
       type = "gem";
     };
-    version = "0.9.0";
+    version = "0.10.0";
   };
 }
