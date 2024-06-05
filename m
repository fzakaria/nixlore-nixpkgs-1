From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flet-client-flutter: pin to flutter 3.19
Date: Wed, 05 Jun 2024 18:58:35 +0000
Message-ID: <317531.patch.c8925c3427e4@nixpkgs.nixlore.dev>
In-Reply-To: <317531@nixpkgs.nixlore.dev>
References: <317531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317531/commits/c8925c3427e4bf5e7bccd3cc2afd84ad221753af
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to start with flutter 3.22. See
https://github.com/NixOS/nixpkgs/issues/313292

(cherry picked from commit 44f3630b91602f20bd7121c3cf49f1dcef38954d)
---
 pkgs/by-name/fl/flet-client-flutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 949e6f929575..73e714c8cfa5 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , pkg-config
-, flutter
+, flutter319
 , gst_all_1
 , libunwind
 , makeWrapper
@@ -16,7 +16,7 @@
 , flet-client-flutter
 }:
 
-flutter.buildFlutterApplication rec {
+flutter319.buildFlutterApplication rec {
   pname = "flet-client-flutter";
   version = "0.22.1";
 
