From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexical: 0.7.2 -> 0.7.3
Date: Tue, 18 Feb 2025 21:50:00 +0000
Message-ID: <383181.patch.954f98d37cde@nixpkgs.nixlore.dev>
In-Reply-To: <383181@nixpkgs.nixlore.dev>
References: <383181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383181/commits/954f98d37cde9f2279f4a69f477b77da5c8ca3bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lexical-lsp/lexical/compare/refs/tags/v0.7.2...v0.7.3

Changelog: https://github.com/lexical-lsp/lexical/releases/tag/v0.7.3
---
 pkgs/by-name/le/lexical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
index e89199f6e416..dbdbfa298ae0 100644
--- a/pkgs/by-name/le/lexical/package.nix
+++ b/pkgs/by-name/le/lexical/package.nix
@@ -9,19 +9,19 @@
 
 beamPackages.mixRelease rec {
   pname = "lexical";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "lexical-lsp";
     repo = "lexical";
     tag = "v${version}";
-    hash = "sha256-mgchXc46sMN1UcgyO8uWusl2bEJr/5PqfwJ2c6j6SoI=";
+    hash = "sha256-p8XSJBX1igwC+ssEJGD8wb/ZYaEgLGozlY8N6spo3cA=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
     inherit pname version src;
 
-    hash = "sha256-Ee8RbLkb7jkdK91G4TAUIlPthBP5OyeynHJGg87UvBI=";
+    hash = "sha256-g6BZGJ33oBDXmjbb/kBfPhart4En/iDlt4yQJYeuBzw=";
   };
 
   installPhase = ''
