From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpgl: 0.5.0 -> 0.6.0
Date: Sat, 02 Mar 2024 07:56:29 +0000
Message-ID: <292746.patch.9342c4b859c3@nixpkgs.nixlore.dev>
In-Reply-To: <292746@nixpkgs.nixlore.dev>
References: <292746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292746/commits/9342c4b859c3394307020a488cb6e46c5d2858de
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenPathGuidingLibrary/openpgl/compare/v0.5.0...v0.6.0

ChangeLog: https://github.com/OpenPathGuidingLibrary/openpgl/releases/tag/v0.6.0
---
 pkgs/by-name/op/openpgl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openpgl/package.nix b/pkgs/by-name/op/openpgl/package.nix
index 76e61b6658d6..4007c951fce5 100644
--- a/pkgs/by-name/op/openpgl/package.nix
+++ b/pkgs/by-name/op/openpgl/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openpgl";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "OpenPathGuidingLibrary";
     repo = "openpgl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dbHmGGiHQkU0KPpQYpY/o0uCWdb3L5namETdOcOREgs=";
+    hash = "sha256-WZ3CveJnGpwlfTp4XBTv6HiCbuLLHllS9uTiZ6fTnSU=";
   };
 
   nativeBuildInputs = [
