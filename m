From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jhentai: 8.0.7 -> 8.0.7+293
Date: Mon, 19 May 2025 05:48:12 +0000
Message-ID: <408604.patch.cb7f039eaa0a@nixpkgs.nixlore.dev>
In-Reply-To: <408604@nixpkgs.nixlore.dev>
References: <408604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408604/commits/cb7f039eaa0a719be03f34f34c2f45b5f4f9080a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jh/jhentai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jh/jhentai/package.nix b/pkgs/by-name/jh/jhentai/package.nix
index e5921b5794f9..4521708ff522 100644
--- a/pkgs/by-name/jh/jhentai/package.nix
+++ b/pkgs/by-name/jh/jhentai/package.nix
@@ -14,13 +14,13 @@
 
 flutter324.buildFlutterApplication rec {
   pname = "jhentai";
-  version = "8.0.7";
+  version = "8.0.7+293";
 
   src = fetchFromGitHub {
     owner = "jiangtian616";
     repo = "JHenTai";
     tag = "v${version}";
-    hash = "sha256-+ZXLtlZ7YPD8CvraDHga4DsTyksFOx6QehdcmZIEFfw=";
+    hash = "sha256-NdGTcVflmzhiTHfpCvck9Kavrt4gaaAHUKLmd4/08kk=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
