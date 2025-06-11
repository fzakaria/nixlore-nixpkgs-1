From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honk: 1.4.2 -> 1.5.1
Date: Wed, 11 Jun 2025 12:50:26 +0000
Message-ID: <415848.patch.9c33eae41596@nixpkgs.nixlore.dev>
In-Reply-To: <415848@nixpkgs.nixlore.dev>
References: <415848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415848/commits/9c33eae415969f32567c3e9f818fd3e7f2c6f370
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/honk/package.nix b/pkgs/by-name/ho/honk/package.nix
index 039ba24333f9..2d8ddf007e89 100644
--- a/pkgs/by-name/ho/honk/package.nix
+++ b/pkgs/by-name/ho/honk/package.nix
@@ -9,11 +9,11 @@
 
 buildGoModule rec {
   pname = "honk";
-  version = "1.4.2";
+  version = "1.5.1";
 
   src = fetchurl {
     url = "https://humungus.tedunangst.com/r/honk/d/honk-${version}.tgz";
-    hash = "sha256-uswlReJzPjkVOazKmMHtetVukunroesqYc8XCJHiOxQ=";
+    hash = "sha256-VOeA2oQNmcEVfvWrKnWWUz6n+WjMuxYQnbqPfWaHGLM=";
   };
   vendorHash = null;
 
