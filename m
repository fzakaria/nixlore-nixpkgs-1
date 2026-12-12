From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] xepub: 1.0.7 -> 1.0.8
Date: Sat, 12 Dec 2026 15:42:14 +0000
Message-ID: <601406.patch.e220b802ceb9@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/e220b802ceb942e60765334f521924408bcefeb7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/xepub/compare/1.0.7...1.0.8
---
 pkgs/by-name/xe/xepub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepub/package.nix b/pkgs/by-name/xe/xepub/package.nix
index 05b033bde70f..48e0393efb92 100644
--- a/pkgs/by-name/xe/xepub/package.nix
+++ b/pkgs/by-name/xe/xepub/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xepub";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "xepub";
     tag = finalAttrs.version;
-    hash = "sha256-mXcg4+hdGdGkGXDG/hgKhHONorNUSSRYRKKWL7Yqghg=";
+    hash = "sha256-X80QAR6+JQzxuzcCQO1YKVZJastGZMvaExYsOcdwcvI=";
   };
 
   strictDeps = true;
