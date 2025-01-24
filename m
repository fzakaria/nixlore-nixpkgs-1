From: "denast" <denast@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusuma: 3.5.0 -> 3.7.0
Date: Fri, 24 Jan 2025 19:43:41 +0000
Message-ID: <376477.patch.e803927113c2@nixpkgs.nixlore.dev>
In-Reply-To: <376477@nixpkgs.nixlore.dev>
References: <376477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376477/commits/e803927113c284a2faa76bb335f8989ad8d7c079
X-GitHub-Login: TheDenast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fusuma/Gemfile.lock | 2 +-
 pkgs/by-name/fu/fusuma/gemset.nix   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fusuma/Gemfile.lock b/pkgs/by-name/fu/fusuma/Gemfile.lock
index b89e3c94971d..8b4fe181b2ec 100644
--- a/pkgs/by-name/fu/fusuma/Gemfile.lock
+++ b/pkgs/by-name/fu/fusuma/Gemfile.lock
@@ -1,7 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    fusuma (3.5.0)
+    fusuma (3.7.0)
     fusuma-plugin-appmatcher (0.7.1)
       fusuma (>= 3.0)
       rexml
diff --git a/pkgs/by-name/fu/fusuma/gemset.nix b/pkgs/by-name/fu/fusuma/gemset.nix
index f1664a2149cc..4361532705fc 100644
--- a/pkgs/by-name/fu/fusuma/gemset.nix
+++ b/pkgs/by-name/fu/fusuma/gemset.nix
@@ -4,10 +4,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vxlfda4mgff9kindrmr47xvn6b591hzvzzsx2y88zq20sn340vy";
+      sha256 = "1h8lj3g5q6cg6lf5axnbw4bpvml3xkf3ipbviw5mg1jh9r3apk5m";
       type = "gem";
     };
-    version = "3.5.0";
+    version = "3.7.0";
   };
   fusuma-plugin-appmatcher = {
     dependencies = [
