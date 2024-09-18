From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_28: 28.1 -> 28.2
Date: Wed, 18 Sep 2024 22:23:40 +0000
Message-ID: <342891.patch.d2e7601de772@nixpkgs.nixlore.dev>
In-Reply-To: <342891@nixpkgs.nixlore.dev>
References: <342891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342891/commits/d2e7601de772705bdbd80ec56482b4ed9539914e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v28.1...v28.2

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v28.2
---
 pkgs/development/libraries/protobuf/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/28.nix b/pkgs/development/libraries/protobuf/28.nix
index a5a03c12ba14..340bac0ffe43 100644
--- a/pkgs/development/libraries/protobuf/28.nix
+++ b/pkgs/development/libraries/protobuf/28.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "28.1";
-    hash = "sha256-D1NjI6nujLnl4jnw9P2L3U+K58KCTOjLTmJhqTTcGuI=";
+    version = "28.2";
+    hash = "sha256-+ogjfmsbPUhqETJyHxoc1gYW/7a/JMc5l1gb/7WDqLE=";
   }
   // args
 )
