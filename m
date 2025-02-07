From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsocks: 1.0.4 -> 1.0.5
Date: Fri, 07 Feb 2025 08:03:40 +0000
Message-ID: <380025.patch.19b71a5bfbd3@nixpkgs.nixlore.dev>
In-Reply-To: <380025@nixpkgs.nixlore.dev>
References: <380025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380025/commits/19b71a5bfbd3962b3f295530fc5f9deb76d3d502
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rofl0r/microsocks/compare/v1.0.4...v1.0.5
---
 pkgs/by-name/mi/microsocks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
index e53fb2d2bc78..8cd33c602e02 100644
--- a/pkgs/by-name/mi/microsocks/package.nix
+++ b/pkgs/by-name/mi/microsocks/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microsocks";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "rofl0r";
     repo = "microsocks";
     rev = "v${version}";
-    hash = "sha256-cB2XMWjoZ1zLAmAfl/nqjdOyBDKZ+xtlEmqsZxjnFn0=";
+    hash = "sha256-5NR2gtm+uMkjmkV/dv3DzSedfNvYpHZgFHVSrybl0Tk=";
   };
 
   installPhase = ''
