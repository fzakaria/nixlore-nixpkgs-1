From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] superlight: 1.0.4 -> 1.0.7
Date: Sat, 12 Dec 2026 15:42:13 +0000
Message-ID: <601406.patch.059d46ba109d@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/059d46ba109d2fbc452c17e404bca87a74675f99
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/superlight/compare/1.0.4...1.0.7
---
 pkgs/by-name/su/superlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superlight/package.nix b/pkgs/by-name/su/superlight/package.nix
index c40183c53488..ce5c01698dfd 100644
--- a/pkgs/by-name/su/superlight/package.nix
+++ b/pkgs/by-name/su/superlight/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlight";
-  version = "1.0.4";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "superlight";
     tag = finalAttrs.version;
-    hash = "sha256-ZS+NmjU7nOkh9i96aZWOon7K21zIBLQrvPVa1IcZkWs=";
+    hash = "sha256-fm2/nRj70laAWhpIgfXOTEhaNW+/0suj/Lbo3RwAZUs=";
   };
 
   strictDeps = true;
