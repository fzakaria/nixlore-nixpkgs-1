From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itamae: update all gems to latest versions
Date: Mon, 26 May 2025 16:37:56 +0000
Message-ID: <411165.patch.fc7dcbfe5b6b@nixpkgs.nixlore.dev>
In-Reply-To: <411165@nixpkgs.nixlore.dev>
References: <411165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411165/commits/fc7dcbfe5b6be4abace94daac204b9da56d27909
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itamae/Gemfile.lock | 6 +++---
 pkgs/by-name/it/itamae/gemset.nix   | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/it/itamae/Gemfile.lock b/pkgs/by-name/it/itamae/Gemfile.lock
index 0dad58c0fb5a..78e05c9d9c38 100644
--- a/pkgs/by-name/it/itamae/Gemfile.lock
+++ b/pkgs/by-name/it/itamae/Gemfile.lock
@@ -7,7 +7,7 @@ GEM
     docker-api (2.4.0)
       excon (>= 0.64.0)
       multi_json
-    ed25519 (1.3.0)
+    ed25519 (1.4.0)
     excon (1.2.5)
       logger
     hashie (5.0.0)
@@ -25,7 +25,7 @@ GEM
     net-telnet (0.2.0)
     schash (0.1.2)
     sfl (2.3)
-    specinfra (2.92.0)
+    specinfra (2.94.0)
       base64
       net-scp
       net-ssh (>= 2.7)
@@ -43,4 +43,4 @@ DEPENDENCIES
   itamae
 
 BUNDLED WITH
-   2.6.2
+   2.6.6
diff --git a/pkgs/by-name/it/itamae/gemset.nix b/pkgs/by-name/it/itamae/gemset.nix
index a9abf91ee919..64125ddd770e 100644
--- a/pkgs/by-name/it/itamae/gemset.nix
+++ b/pkgs/by-name/it/itamae/gemset.nix
@@ -48,10 +48,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zb2dr2ihb1qiknn5iaj1ha1w9p7lj9yq5waasndlfadz225ajji";
+      sha256 = "01n5rbyws1ijwc5dw7s88xx3zzacxx9k97qn8x11b6k8k18pzs8n";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.4.0";
   };
   excon = {
     dependencies = [ "logger" ];
@@ -174,10 +174,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0aswlmhh152c974i8bn8d90kjbwadp0bjgs9kgpxxb3vffsfxc1w";
+      sha256 = "1m7vplx6w0w0mmij6n7zgc68kd1xbkhyb4qg25vmk8p21nbjbw6j";
       type = "gem";
     };
-    version = "2.92.0";
+    version = "2.94.0";
   };
   thor = {
     groups = [ "default" ];
