From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yubioath-flutter: pin to flutter 3.19
Date: Wed, 05 Jun 2024 18:58:33 +0000
Message-ID: <317531.patch.545e6820f0e1@nixpkgs.nixlore.dev>
In-Reply-To: <317531@nixpkgs.nixlore.dev>
References: <317531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317531/commits/545e6820f0e1e1cdd06afd36b876a835f81b9129
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to start with flutter 3.22. See
https://github.com/NixOS/nixpkgs/issues/313292

(cherry picked from commit 8e1bad95481d9fdee1cc8416c40c93c7c58d7b8b)
---
 pkgs/applications/misc/yubioath-flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
index 0611655da1bc..da5cb37a978b 100644
--- a/pkgs/applications/misc/yubioath-flutter/default.nix
+++ b/pkgs/applications/misc/yubioath-flutter/default.nix
@@ -1,5 +1,5 @@
 { lib
-, flutter
+, flutter319
 , python3
 , fetchFromGitHub
 , pcre2
@@ -11,7 +11,7 @@
 , removeReferencesTo
 }:
 
-flutter.buildFlutterApplication rec {
+flutter319.buildFlutterApplication rec {
   pname = "yubioath-flutter";
   version = "6.4.0";
 
