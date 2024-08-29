From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zx: 8.1.4 -> 8.1.5
Date: Thu, 29 Aug 2024 00:33:04 +0000
Message-ID: <338066.patch.85007e0daf01@nixpkgs.nixlore.dev>
In-Reply-To: <338066@nixpkgs.nixlore.dev>
References: <338066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338066/commits/85007e0daf0157c6ba7787a31fedefdf5a58146c
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/zx/compare/8.1.4...8.1.5
Changelog: https://github.com/google/zx/releases/tag/8.1.5
---
 pkgs/tools/system/zx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/zx/default.nix b/pkgs/tools/system/zx/default.nix
index 9c30432705f6..37021481d105 100644
--- a/pkgs/tools/system/zx/default.nix
+++ b/pkgs/tools/system/zx/default.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "zx";
-  version = "8.1.4";
+  version = "8.1.5";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
     rev = version;
-    hash = "sha256-9B/X7lOaNTXRGIteGDnLexVF8joo1m+xsfaqxTL2150=";
+    hash = "sha256-CeFUALi5MXQqd/LwSsyi6sBTFJpZGfCCMuD7Moyk9hM=";
   };
 
-  npmDepsHash = "sha256-HNaREvW8opvxjZWJ7cFrIoF1JELWBemr8VB9DyYdNfA=";
+  npmDepsHash = "sha256-yhy2bTXeBYxGaLYb2by+7Y5DfKJ04hroYiOIvwcBojY=";
 
   passthru.updateScript = nix-update-script { };
 
