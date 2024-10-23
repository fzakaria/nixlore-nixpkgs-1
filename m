From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protobuf: 28.2 -> 28.3
Date: Wed, 23 Oct 2024 07:53:39 +0000
Message-ID: <350660.patch.5f6c78c303e2@nixpkgs.nixlore.dev>
In-Reply-To: <350660@nixpkgs.nixlore.dev>
References: <350660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350660/commits/5f6c78c303e281fbd13ff75d5d32ef39b71333d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v28.2...v28.3

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v28.3
---
 pkgs/development/libraries/protobuf/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/28.nix b/pkgs/development/libraries/protobuf/28.nix
index 340bac0ffe43..ae6940fa050e 100644
--- a/pkgs/development/libraries/protobuf/28.nix
+++ b/pkgs/development/libraries/protobuf/28.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "28.2";
-    hash = "sha256-+ogjfmsbPUhqETJyHxoc1gYW/7a/JMc5l1gb/7WDqLE=";
+    version = "28.3";
+    hash = "sha256-+bb5RxITzxuX50ItmpQhWEG1kMfvlizWTMJJzwlhhYM=";
   }
   // args
 )
