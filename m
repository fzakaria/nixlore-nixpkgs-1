From: "FlafyDev" <flafyarazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] buildDartApplication: fix note about fixed-output derivation
Date: Wed, 25 Oct 2023 13:49:52 +0000
Message-ID: <263345.patch.b0a2d432da49@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/b0a2d432da49753a6edde30feb597474a9557aef
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/generators.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
index 91b92af9f980..f01a09305dba 100644
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ b/pkgs/build-support/dart/build-dart-application/generators.nix
@@ -16,7 +16,7 @@
 , ...
 }@args:
 
-# This is a fixed-output derivation and setup hook that can be used to fetch dependencies for Dart projects.
+# This is a derivation and setup hook that can be used to fetch dependencies for Dart projects.
 # It is designed to be placed in the nativeBuildInputs of a derivation that builds a Dart package.
 # Providing the buildDrvArgs argument is highly recommended.
 let
