From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresql_14: 14.17 -> 14.18
Date: Wed, 07 May 2025 18:39:11 +0000
Message-ID: <405012.patch.3d31408671c9@nixpkgs.nixlore.dev>
In-Reply-To: <405012@nixpkgs.nixlore.dev>
References: <405012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405012/commits/3d31408671c96d4890f379a7efcbd91ad5210d24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43873fd4aac2dec9749486e5a05de7ece195d711)
---
 pkgs/servers/sql/postgresql/14.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/14.nix b/pkgs/servers/sql/postgresql/14.nix
index 0268d59f5188..c543e329dffc 100644
--- a/pkgs/servers/sql/postgresql/14.nix
+++ b/pkgs/servers/sql/postgresql/14.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "14.17";
-  rev = "refs/tags/REL_14_17";
-  hash = "sha256-BvmfxHHTcxRkWZoawvHanQeAuqHnQIh77RQjxPo5fuI=";
+  version = "14.18";
+  rev = "refs/tags/REL_14_18";
+  hash = "sha256-pGPTq4I8WQnysVh3hHi/1Fto5vqtIbdGBu7EyBonIoo=";
   muslPatches = {
     disable-test-collate-icu-utf8 = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql14/disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7";
