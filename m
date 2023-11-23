From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_mpvScripts.thumbfast:_unstable-2023-06-06_=E2=86=92?= =?utf-8?q?_2023-06-08?=
Date: Thu, 23 Nov 2023 10:43:20 +0000
Message-ID: <269424.patch.77d8247502c0@nixpkgs.nixlore.dev>
In-Reply-To: <269424@nixpkgs.nixlore.dev>
References: <269424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269424/commits/77d8247502c0b4c4d7bb16f6718fcc3584bfa405
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes a bugfix for `audio=no` case.

(cherry picked from commit 9a360a73c083476000b9a8c7a5b367aedffaf919)
---
 pkgs/applications/video/mpv/scripts/thumbfast.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/thumbfast.nix b/pkgs/applications/video/mpv/scripts/thumbfast.nix
index f7a692efb3bc..0226074ca31b 100644
--- a/pkgs/applications/video/mpv/scripts/thumbfast.nix
+++ b/pkgs/applications/video/mpv/scripts/thumbfast.nix
@@ -7,8 +7,8 @@ buildLua {
   src = fetchFromGitHub {
     owner = "po5";
     repo = "thumbfast";
-    rev = "6f1d92da25a7b807427f55f085e7ad4d60c4e0d7";
-    hash = "sha256-7CCxMPmZZRDIcWn+YbV4xzZFL80qZS5UFA25E+Y2P2Q=";
+    rev = "4241c7daa444d3859b51b65a39d30e922adb87e9";
+    hash = "sha256-7EnFJVjEzqhWXAvhzURoOp/kad6WzwyidWxug6u8lVw=";
   };
 
   postPatch = ''
