From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: 31.0 -> 31.1
Date: Wed, 28 May 2025 19:47:03 +0000
Message-ID: <411854.patch.ae248486e147@nixpkgs.nixlore.dev>
In-Reply-To: <411854@nixpkgs.nixlore.dev>
References: <411854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411854/commits/ae248486e147c505f36fb56299a2e505680d1483
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v31.0...v31.1

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v31.1
---
 pkgs/development/libraries/protobuf/31.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/31.nix b/pkgs/development/libraries/protobuf/31.nix
index 096a43da9816..c95cb6300e43 100644
--- a/pkgs/development/libraries/protobuf/31.nix
+++ b/pkgs/development/libraries/protobuf/31.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "31.0";
-    hash = "sha256-Y1qTHFl9xItaIs5u3mr+US1d1KmIfVJXqC7q4AA2U/w=";
+    version = "31.1";
+    hash = "sha256-E8q8XupOXoCFpXyGNHArfBmVm6ebfDgaJlJyvMqpveU=";
   }
   // args
 )
