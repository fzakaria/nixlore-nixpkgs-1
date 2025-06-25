From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-graphics-compiler: 2.11.7 -> 2.12.5
Date: Wed, 25 Jun 2025 17:27:58 +0000
Message-ID: <419976.patch.4849ec19208e@nixpkgs.nixlore.dev>
In-Reply-To: <419976@nixpkgs.nixlore.dev>
References: <419976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419976/commits/4849ec19208e717e161479b63bfdefa69637ee36
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/intel/intel-graphics-compiler/compare/refs/tags/v2.11.7...refs/tags/v2.12.5

Changelog: https://github.com/intel/intel-graphics-compiler/releases/tag/refs/tags/v2.12.5
---
 pkgs/by-name/in/intel-graphics-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
index 7dc30a5f3237..ee9075088e9c 100644
--- a/pkgs/by-name/in/intel-graphics-compiler/package.nix
+++ b/pkgs/by-name/in/intel-graphics-compiler/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "intel-graphics-compiler";
-  version = "2.11.7";
+  version = "2.12.5";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-graphics-compiler";
     tag = "v${version}";
-    hash = "sha256-bGH+cgWI3bRgOhSBgQUrHPiCQ68EfAxG+iM6vs8VjhU=";
+    hash = "sha256-1no41/YUr63OwPEaFFP/7n5GxfZqprCLk37zq60O2eM=";
   };
 
   postPatch = ''
