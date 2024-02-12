From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feishin: 0.5.1 -> 0.5.3
Date: Mon, 12 Feb 2024 05:08:11 +0000
Message-ID: <288210.patch.b488ed921d68@nixpkgs.nixlore.dev>
In-Reply-To: <288210@nixpkgs.nixlore.dev>
References: <288210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288210/commits/b488ed921d6884c17580ecf894c05b8988191846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeffvli/feishin/compare/refs/tags/v0.5.1...v0.5.3

Changelog: https://github.com/jeffvli/feishin/releases/tag/v0.5.3
---
 pkgs/applications/audio/feishin/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
index bf10a2f3d02e..1df19f72b6f3 100644
--- a/pkgs/applications/audio/feishin/default.nix
+++ b/pkgs/applications/audio/feishin/default.nix
@@ -1,23 +1,23 @@
 { lib
 , buildNpmPackage
 , fetchFromGitHub
-, electron_25
+, electron_27
 }:
 
 let
-  electron = electron_25;
+  electron = electron_27;
 in buildNpmPackage rec {
   pname = "feishin";
-  version = "0.5.1";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7L1KufMiwqWgTvv7E1bDNL+epvNb5iLXI4Gee8w17qs=";
+    hash = "sha256-yzaWOucz1lPWFlknPc8g74LfX/pFFQ2JRYSgauNGMRQ=";
   };
 
-  npmDepsHash = "sha256-TuNkVhNNOB23QnMXiGBWhDI0JXWnWdfI9MLvMq5xzJ8=";
+  npmDepsHash = "sha256-Fa59nwkkMHp9GNY8piAz3usNU4lhTzwonlmowFf5qqY=";
 
   postPatch = ''
     substituteInPlace package.json \
