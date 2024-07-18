From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: use jdk headless
Date: Thu, 18 Jul 2024 02:58:37 +0000
Message-ID: <328078.patch.904f652b6dbd@nixpkgs.nixlore.dev>
In-Reply-To: <328078@nixpkgs.nixlore.dev>
References: <328078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328078/commits/904f652b6dbdd9a2318d746fdae9055e5555d6cb
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index cb7a089947b9..609411993e81 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
 , makeWrapper
-, jre_headless
+, jdk_headless
 , jre_minimal
 , maven
 , writeScript
@@ -15,7 +15,7 @@ let
       "java.logging"
       "java.xml"
     ];
-    jdk = jre_headless;
+    jdk = jdk_headless;
   };
 in
 maven.buildMavenPackage rec {
