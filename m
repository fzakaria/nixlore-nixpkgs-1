From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: Bump google-protobuf
Date: Mon, 24 Mar 2025 18:43:04 +0000
Message-ID: <392814.patch.08c3b8a7bb4c@nixpkgs.nixlore.dev>
In-Reply-To: <392814@nixpkgs.nixlore.dev>
References: <392814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392814/commits/08c3b8a7bb4c81f50574e72fe055175ef6531b01
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works around https://github.com/NixOS/nixpkgs/issues/380220
---
 pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock | 6 +++---
 pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix   | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock b/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
index 361daa0c7037..3bda34c56104 100644
--- a/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
+++ b/pkgs/servers/web-apps/discourse/rubyEnv/Gemfile.lock
@@ -156,13 +156,13 @@ GEM
     fspath (3.1.2)
     globalid (1.2.1)
       activesupport (>= 6.1)
-    google-protobuf (4.27.2)
+    google-protobuf (4.27.3)
       bigdecimal
       rake (>= 13)
-    google-protobuf (4.27.2-arm64-darwin)
+    google-protobuf (4.27.3-arm64-darwin)
       bigdecimal
       rake (>= 13)
-    google-protobuf (4.27.2-x86_64-darwin)
+    google-protobuf (4.27.3-x86_64-darwin)
       bigdecimal
       rake (>= 13)
     guess_html_encoding (0.0.11)
diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix b/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
index df6e08bb6e46..a10e9e6a07fa 100644
--- a/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
+++ b/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
@@ -958,10 +958,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vwnr6fmxig4pkag86yzbznpxk8ii7rhjz0rrprkqvnymhhfnscz";
+      sha256 = "sha256-54DJ6acP8T2RncEoTXTURhNBUCY6RMBRJuEizQc3wBc=";
       type = "gem";
     };
-    version = "4.27.2";
+    version = "4.27.3";
   };
   guess_html_encoding = {
     groups = [ "default" ];
