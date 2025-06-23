From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jhentai: 8.0.7 -> 8.0.8+295
Date: Mon, 23 Jun 2025 20:46:28 +0000
Message-ID: <419376.patch.b4ec6dffe952@nixpkgs.nixlore.dev>
In-Reply-To: <419376@nixpkgs.nixlore.dev>
References: <419376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419376/commits/b4ec6dffe9522615a41249a71a546b6ef48039d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index e5921b5794f9..d51bb99fe94e 100644
--- a/pkgs/by-name/jh/jhentai/package.nix
+++ b/pkgs/by-name/jh/jhentai/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  flutter324,
+  flutter329,
   fetchFromGitHub,
   autoPatchelfHook,
   webkitgtk_4_1,
@@ -12,15 +12,15 @@
   gitUpdater,
 }:
 
-flutter324.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "jhentai";
-  version = "8.0.7";
+  version = "8.0.8+295";
 
   src = fetchFromGitHub {
     owner = "jiangtian616";
     repo = "JHenTai";
     tag = "v${version}";
-    hash = "sha256-+ZXLtlZ7YPD8CvraDHga4DsTyksFOx6QehdcmZIEFfw=";
+    hash = "sha256-GK+iceh/G3afLbhGXqXx5IwFHsQKoIQsf3ybogp9ZFo=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
