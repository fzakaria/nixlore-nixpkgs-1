From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_25: 25.7 -> 25.8
Date: Tue, 27 May 2025 22:14:33 +0000
Message-ID: <411550.patch.a940520faaad@nixpkgs.nixlore.dev>
In-Reply-To: <411550@nixpkgs.nixlore.dev>
References: <411550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411550/commits/a940520faaad4ee0e5bc4416eb0a2337535eeac2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v25.7...v25.8

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v25.8
---
 pkgs/development/libraries/protobuf/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/25.nix b/pkgs/development/libraries/protobuf/25.nix
index 9dafc4b2a40c..6d1d6253bc19 100644
--- a/pkgs/development/libraries/protobuf/25.nix
+++ b/pkgs/development/libraries/protobuf/25.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "25.7";
-    hash = "sha256-tCl37I/6iXtfGPw/HVZYdudJWYdzPfnN7piLDpR/bgk=";
+    version = "25.8";
+    hash = "sha256-UUUblMKN1xFknFtanq5MRVQ57dzhOV9sPqlw1J37aNE=";
   }
   // args
 )
