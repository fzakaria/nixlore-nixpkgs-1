From: "James McMurray" <jamesmcm03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _2ship2harkinian 1.0.2 -> 1.1.2
Date: Thu, 19 Jun 2025 22:02:03 +0000
Message-ID: <418275.patch.0946ddffd154@nixpkgs.nixlore.dev>
In-Reply-To: <418275@nixpkgs.nixlore.dev>
References: <418275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418275/commits/0946ddffd154e61dd7198fc6e54199d37e02d0e9
X-GitHub-Login: jamesmcm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2ship2harkinian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index 59bddcc473a5..0e93d57ffc72 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -97,13 +97,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "2ship2harkinian";
-  version = "1.0.2";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "HarbourMasters";
     repo = "2ship2harkinian";
     tag = finalAttrs.version;
-    hash = "sha256-1iSFzroKxwFpsIGNMetSlQKTKRWCy7QtgCTepFdSeY8=";
+    hash = "sha256-lsq2CCDOYZKYntu3B0s4PidpZ3EjyIPSSpHpmq4XN9U=";
     fetchSubmodules = true;
   };
 
