From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] woodpecker-{agent,cli,server}: 2.8.3 -> 3.0.0
Date: Tue, 21 Jan 2025 17:59:49 +0000
Message-ID: <375606.patch.d9e092292351@nixpkgs.nixlore.dev>
In-Reply-To: <375606@nixpkgs.nixlore.dev>
References: <375606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375606/commits/d9e0922923517278ab684f992b72dc97d317ca58
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/woodpecker-ci/woodpecker/releases/tag/v3.0.0

diff: https://github.com/woodpecker-ci/woodpecker/compare/v2.8.3...v3.0.0
---
 .../tools/continuous-integration/woodpecker/common.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 22d8adaf2454..24b3384e792a 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,7 +1,7 @@
 { lib, fetchzip }:
 let
-  version = "2.8.3";
-  srcHash = "sha256-/Ozzibz2BhVSxQeH9tg3cC5uVl0gEA/Hw2AMOELW/I8=";
+  version = "3.0.0";
+  srcHash = "sha256-AM+qMTbvlLOLtuADJGWKRmeqwK+ssV7YxydOsx+L8Nc=";
   # The tarball contains vendored dependencies
   vendorHash = null;
 in
@@ -37,7 +37,7 @@ in
   ldflags = [
     "-s"
     "-w"
-    "-X go.woodpecker-ci.org/woodpecker/v2/version.Version=${version}"
+    "-X go.woodpecker-ci.org/woodpecker/v3/version.Version=${version}"
   ];
 
   meta = with lib; {
