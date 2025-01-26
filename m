From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_25: 25.5 -> 25.6
Date: Sun, 26 Jan 2025 16:49:40 +0000
Message-ID: <377041.patch.82506de0d72d@nixpkgs.nixlore.dev>
In-Reply-To: <377041@nixpkgs.nixlore.dev>
References: <377041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377041/commits/82506de0d72de67eeba6c6d123480d7f456b95a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v25.5...v25.6

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v25.6
---
 pkgs/development/libraries/protobuf/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/25.nix b/pkgs/development/libraries/protobuf/25.nix
index d5569ec3ce20..908252beab26 100644
--- a/pkgs/development/libraries/protobuf/25.nix
+++ b/pkgs/development/libraries/protobuf/25.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "25.5";
-    hash = "sha256-DFLlk4T8ODo3lmvrANlkIsrmDXZHmqMPTYxDWaz56qA=";
+    version = "25.6";
+    hash = "sha256-pXZGffQXjAUXworfcr75BrkADamC9pKZXNK0l/Bvk9g=";
   }
   // args
 )
