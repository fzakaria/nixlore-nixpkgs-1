From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind.meta.homepage: update
Date: Sat, 31 Aug 2024 06:56:14 +0000
Message-ID: <338562.patch.fc295defd853@nixpkgs.nixlore.dev>
In-Reply-To: <338562@nixpkgs.nixlore.dev>
References: <338562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338562/commits/fc295defd853379ced321fd0b313d6717b0642d6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old one redirects here.  Good to use HTTPS.
---
 pkgs/development/tools/analysis/valgrind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index 547f07d2ee6d..c54fb7bfeeab 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    homepage = "http://www.valgrind.org/";
+    homepage = "https://valgrind.org/";
     description = "Debugging and profiling tool suite";
 
     longDescription = ''
