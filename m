From: "evelant" <andrew@taskheroics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: 2.0.4 -> 2.0.6
Date: Wed, 19 Jun 2024 18:47:20 +0000
Message-ID: <321092.patch.326dd78303c3@nixpkgs.nixlore.dev>
In-Reply-To: <321092@nixpkgs.nixlore.dev>
References: <321092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321092/commits/326dd78303c36d7bcf30fd2ccf0f12e4193eeb2e
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 0ac32994b00d..7a273545274b 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -76,12 +76,12 @@ in {
 
   nim-unwrapped-2 = stdenv.mkDerivation (finalAttrs: {
     pname = "nim-unwrapped";
-    version = "2.0.4";
+    version = "2.0.6";
     strictDeps = true;
 
     src = fetchurl {
       url = "https://nim-lang.org/download/nim-${finalAttrs.version}.tar.xz";
-      hash = "sha256-cVJr0HQ53I43j6Gm60B+2hKY8fPU30R23KDjyjy+Pwk=";
+      hash = "sha256-+81dcxdDrewrO7m89vX9mT7RGyUPlXFmvr8yjzB8umo=";
     };
 
     buildInputs = [ boehmgc openssl pcre readline sqlite ]
