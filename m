From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] protobuf: 28.0 -> 28.1
Date: Thu, 19 Sep 2024 03:42:57 +0000
Message-ID: <342949.patch.349dd99ac7fb@nixpkgs.nixlore.dev>
In-Reply-To: <342949@nixpkgs.nixlore.dev>
References: <342949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342949/commits/349dd99ac7fbeb8d60721412a65206951324a227
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v28.0...v28.1

Changelog: https://github.com/protocolbuffers/protobuf/releases/v28.1
---
 pkgs/development/libraries/protobuf/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/28.nix b/pkgs/development/libraries/protobuf/28.nix
index 215182b3f45e..a5a03c12ba14 100644
--- a/pkgs/development/libraries/protobuf/28.nix
+++ b/pkgs/development/libraries/protobuf/28.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "28.0";
-    hash = "sha256-dAyXtBPeZAhmAOWbG1Phh57fqMmkH2AbDUr+8A+irJQ=";
+    version = "28.1";
+    hash = "sha256-D1NjI6nujLnl4jnw9P2L3U+K58KCTOjLTmJhqTTcGuI=";
   }
   // args
 )
