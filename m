From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: clean up jdk and jre confusion
Date: Wed, 17 Jul 2024 13:21:40 +0000
Message-ID: <327915.patch.2deeedd049dd@nixpkgs.nixlore.dev>
In-Reply-To: <327915@nixpkgs.nixlore.dev>
References: <327915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327915/commits/2deeedd049dd97a09e41d7c126e50091b8026174
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemminx/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index cb7a089947b9..ac887c155b9d 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchFromGitHub
 , makeWrapper
-, jre_headless
 , jre_minimal
 , maven
 , writeScript
@@ -15,7 +14,6 @@ let
       "java.logging"
       "java.xml"
     ];
-    jdk = jre_headless;
   };
 in
 maven.buildMavenPackage rec {
