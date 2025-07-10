From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpsolve: 3.2.1 -> 3.2.2
Date: Thu, 10 Jul 2025 17:59:23 +0000
Message-ID: <424115.patch.91bdcc0f29ee@nixpkgs.nixlore.dev>
In-Reply-To: <424115@nixpkgs.nixlore.dev>
References: <424115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424115/commits/91bdcc0f29ee42a62f56015f3b05a17b281982ea
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/robol/MPSolve/commit/de7ebfc7afc4834a0c9f92a04be7abdf5943d446
---
 pkgs/applications/science/math/mpsolve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/mpsolve/default.nix b/pkgs/applications/science/math/mpsolve/default.nix
index b5b0b2c9823a..7d314c6842a9 100644
--- a/pkgs/applications/science/math/mpsolve/default.nix
+++ b/pkgs/applications/science/math/mpsolve/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpsolve";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "robol";
     repo = "MPSolve";
-    rev = finalAttrs.version;
-    hash = "sha256-7lYwInodKj02G76xqhp/6e9MCzPY80gsAW3vTMNsfdA=";
+    rev = "de7ebfc7afc4834a0c9f92a04be7abdf5943d446";
+    hash = "sha256-BGXvNxWUbto0yMIpEIxZ9wOYv9w0ev4OgVcniNYIKoU=";
   };
 
   nativeBuildInputs = [
