From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker-server: 2.7.1 -> 2.7.2
Date: Sun, 03 Nov 2024 18:37:09 +0000
Message-ID: <353462.patch.38008f81f7a5@nixpkgs.nixlore.dev>
In-Reply-To: <353462@nixpkgs.nixlore.dev>
References: <353462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353462/commits/38008f81f7a57b957058e4febd294316185bba7d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/woodpecker-ci/woodpecker/releases/tag/v2.7.2
(cherry picked from commit 688e0e14c4cbb2574561aa156d16a1f2fc9c35ad)
---
 .../tools/continuous-integration/woodpecker/common.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 9a27f7050ac8..0c15fdc3e752 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,7 +1,7 @@
 { lib, fetchzip }:
 let
-  version = "2.7.1";
-  srcHash = "sha256-x9eCBxrujIJ0kwN5jyn7FKu7uyN+pIBCVDLckhiUzmM=";
+  version = "2.7.2";
+  srcHash = "sha256-p4PH/rRcswrKVO1uEykCa0wgrJvawp58oD6/kLRxoS4=";
   # The tarball contains vendored dependencies
   vendorHash = null;
 in
