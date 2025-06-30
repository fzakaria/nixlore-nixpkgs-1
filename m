From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sideswap: 1.8.0 -> 1.8.1
Date: Mon, 30 Jun 2025 13:08:08 +0000
Message-ID: <421242.patch.304f7d1cb102@nixpkgs.nixlore.dev>
In-Reply-To: <421242@nixpkgs.nixlore.dev>
References: <421242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421242/commits/304f7d1cb102a6163c97a59142758aed6c83b92e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideswap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
index 600a25c27387..fd7dcec14465 100644
--- a/pkgs/by-name/si/sideswap/package.nix
+++ b/pkgs/by-name/si/sideswap/package.nix
@@ -16,13 +16,13 @@ in
 
 flutter332.buildFlutterApplication rec {
   pname = "sideswap";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "sideswap-io";
     repo = "sideswapclient";
     tag = "v${version}";
-    hash = "sha256-IUUMlaEIUil07nhjep1I+F1WEWakQZfhy42ZlnyRLcQ=";
+    hash = "sha256-4lVBsQMAmdkAhZva8pb2pzegFBzkqBXv7rSRtsBgdtg=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
