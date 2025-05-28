From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_29: 29.4 -> 29.5
Date: Wed, 28 May 2025 22:36:50 +0000
Message-ID: <411912.patch.f2b40cdb8ec8@nixpkgs.nixlore.dev>
In-Reply-To: <411912@nixpkgs.nixlore.dev>
References: <411912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411912/commits/f2b40cdb8ec8f81496ab80c846e5382838517d14
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v29.4...v29.5

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v29.5
---
 pkgs/development/libraries/protobuf/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/29.nix b/pkgs/development/libraries/protobuf/29.nix
index 21b6c368965e..d36ab072b3d7 100644
--- a/pkgs/development/libraries/protobuf/29.nix
+++ b/pkgs/development/libraries/protobuf/29.nix
@@ -2,8 +2,8 @@
 
 callPackage ./generic.nix (
   {
-    version = "29.4";
-    hash = "sha256-02MeQ8+1dqQI1B3szkdsz3dts3YmtwXK7gkriUtBEbU=";
+    version = "29.5";
+    hash = "sha256-nraqBM87DJYU69Zx0dV9OMnI0Jhn8Axg8DvzUQDQ90Y=";
   }
   // args
 )
