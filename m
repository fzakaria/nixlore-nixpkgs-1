From: "Dmitrii Stepanidenko" <dimitrij.stepanidenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker_{server,agent,cli} 3.1.0 -> 3.3.0
Date: Thu, 06 Mar 2025 19:47:33 +0000
Message-ID: <387703.patch.e12d25eb50cb@nixpkgs.nixlore.dev>
In-Reply-To: <387703@nixpkgs.nixlore.dev>
References: <387703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387703/commits/e12d25eb50cbdf5a105f0b43eb9435df1f3961c3
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/woodpecker/common.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 66f535b19b7c..fd106599fcaa 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,7 +1,7 @@
 { lib, fetchzip }:
 let
-  version = "3.1.0";
-  srcHash = "sha256-RuO2n0kgx13DWuZIowsiS5RovSFvq0kqwaj5Uz7IykI=";
+  version = "3.3.0";
+  srcHash = "sha256-f0XQ3cbao8IM5toSkxvul7pp1L89N9oiEo3Yx3mkGhg=";
   # The tarball contains vendored dependencies
   vendorHash = null;
 in
