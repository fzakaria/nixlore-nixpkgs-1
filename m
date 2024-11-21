From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zettlr: 3.2.0 -> 3.3.1
Date: Thu, 21 Nov 2024 04:06:42 +0000
Message-ID: <357759.patch.32f1b9bdb3ea@nixpkgs.nixlore.dev>
In-Reply-To: <357759@nixpkgs.nixlore.dev>
References: <357759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357759/commits/32f1b9bdb3ea19f5c9bfd301dc4d4dcccef8ea8b
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Zettlr/Zettlr/compare/v3.2.0...v3.3.1

Bumped to Electron 33 in https://github.com/Zettlr/Zettlr/commit/faa1f1e1d93993f3ed4f1ad49bd98391c18343ce
---
 pkgs/applications/misc/zettlr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
index 7ac5133d11b9..4054aaf1c37c 100644
--- a/pkgs/applications/misc/zettlr/default.nix
+++ b/pkgs/applications/misc/zettlr/default.nix
@@ -2,7 +2,7 @@
 
 builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   zettlr = {
-    version = "3.2.0";
-    hash = "sha256-gttDGWFJ/VmOyqgOSKnCqqPtNTKJd1fmDpa0ZAX3xc8=";
+    version = "3.3.1";
+    hash = "sha256-jKqe3dEWEtg/SqY2sfgi+AaPOk2fn4tfEMhNDGlJMQw=";
   };
 }
