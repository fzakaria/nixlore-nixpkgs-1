From: "Parker Lougheed" <parlough@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: update homepage link
Date: Wed, 25 Oct 2023 20:19:07 +0000
Message-ID: <263428.patch.0b052619be57@nixpkgs.nixlore.dev>
In-Reply-To: <263428@nixpkgs.nixlore.dev>
References: <263428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263428/commits/0b052619be57c967f21daf26abd20a9676d2702c
X-GitHub-Login: parlough
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dart for the past few years has used https://dart.dev rather than https://dartlang.org. This change updates the Dart package's homepage link to the new dart.dev version.
---
 pkgs/development/compilers/dart/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index b0893562c2dd..ee10acbdeb7c 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    homepage = "https://www.dartlang.org/";
+    homepage = "https://dart.dev";
     maintainers = with maintainers; [ grburst ];
     description = "Scalable programming language, with robust libraries and runtimes, for building web, server, and mobile apps";
     longDescription = ''
