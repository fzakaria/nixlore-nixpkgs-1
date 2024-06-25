From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oils-for-unix: 0.21.0 -> 0.22.0
Date: Tue, 25 Jun 2024 09:49:53 +0000
Message-ID: <322355.patch.615cd33c8cce@nixpkgs.nixlore.dev>
In-Reply-To: <322355@nixpkgs.nixlore.dev>
References: <322355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322355/commits/615cd33c8cce6aa7687b63aab3ad3f2e1ec47f26
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b461eef2ed98ce4bef669b178a9a87fedfbe7499)
---
 pkgs/by-name/oi/oils-for-unix/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oi/oils-for-unix/package.nix b/pkgs/by-name/oi/oils-for-unix/package.nix
index f477d66d8a07..011a5c32db63 100644
--- a/pkgs/by-name/oi/oils-for-unix/package.nix
+++ b/pkgs/by-name/oi/oils-for-unix/package.nix
@@ -2,16 +2,17 @@
 
 let
   readline-all = symlinkJoin {
-    name = "readline-all"; paths = [ readline readline.dev ];
+    name = "readline-all";
+    paths = [ readline readline.dev ];
   };
 in
 stdenv.mkDerivation rec {
   pname = "oils-for-unix";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchurl {
     url = "https://www.oilshell.org/download/oils-for-unix-${version}.tar.gz";
-    hash = "sha256-g8uEK68J9BsCHEvJGDgsKUmsuR1MvChEC9A00Y2sZU4=";
+    hash = "sha256-etZK2VH6qbj9MQ/BffCpMpHgQat1MRrKG8hcu/p61F8=";
   };
 
   postPatch = ''
