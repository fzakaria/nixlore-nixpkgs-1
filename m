From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josh: 26.08.28 -> 26.12.04
Date: Wed, 09 Dec 2026 21:13:39 +0000
Message-ID: <600025.patch.05692a2c1ff9@nixpkgs.nixlore.dev>
In-Reply-To: <600025@nixpkgs.nixlore.dev>
References: <600025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600025/commits/05692a2c1ff9c1eb81d06e05a314af09dd4827fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209211339.YxwXkteKqlzaGKV1Yx9RPixGoDWfNc8xDrgR0SQZZZA@z>

Co-Authored-By: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/by-name/jo/josh/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/josh/package.nix b/pkgs/by-name/jo/josh/package.nix
index 26d14edc877a..a18d905a5209 100644
--- a/pkgs/by-name/jo/josh/package.nix
+++ b/pkgs/by-name/jo/josh/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "26.08.28";
+  version = "26.12.04";
 in
 
 rustPlatform.buildRustPackage {
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage {
     owner = "josh-project";
     repo = "josh";
     rev = "r${version}";
-    hash = "sha256-9n4SO275NK3ioQVOW+mhTLr9UXnjsmqxjYV2trmlOp4=";
+    hash = "sha256-SWIR6HYU7dU0eEYJXfcUo+x1bMHX6Ub8rhI2hE1kC9Q=";
   };
 
-  cargoHash = "sha256-rUL7GJmHTmOGAybSSoWFPeulDds/9GgYoEDg3nJ5O48=";
+  cargoHash = "sha256-hA25aFoE5905uS8gJctvK8gickXxrw/VoQNTSGwOpbQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -44,6 +44,8 @@ rustPlatform.buildRustPackage {
     git
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   cargoBuildFlags = [ "--workspace" ];
   # hyperlink_is_plain_text_when_not_a_tty assumes stderr is not a tty, which
   # does not hold during a nix build (the builder's stderr is a tty).
