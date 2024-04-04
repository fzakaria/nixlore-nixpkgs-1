From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snyk: 1.1286.3 -> 1.1287.0
Date: Thu, 04 Apr 2024 09:41:50 +0000
Message-ID: <301495.patch.44a54eecc1dc@nixpkgs.nixlore.dev>
In-Reply-To: <301495@nixpkgs.nixlore.dev>
References: <301495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301495/commits/44a54eecc1dca3cc079dfa325aca592d3c00bb83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/snyk/cli/compare/refs/tags/v1.1286.3...v1.1287.0

Changelog: https://github.com/snyk/cli/releases/tag/v1.1287.0
---
 pkgs/development/tools/analysis/snyk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/snyk/default.nix b/pkgs/development/tools/analysis/snyk/default.nix
index 633edf5c9733..dfaba8bc369a 100644
--- a/pkgs/development/tools/analysis/snyk/default.nix
+++ b/pkgs/development/tools/analysis/snyk/default.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage rec {
   pname = "snyk";
-  version = "1.1286.3";
+  version = "1.1287.0";
 
   src = fetchFromGitHub {
     owner = "snyk";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-3Cr4/rXbGyP3rU/e824RraiN+Tqm4l3x8m8blR9d5Fc=";
+    hash = "sha256-d5MafGgxtecBzAkFxx+vi1a4ZQiVDJaISld7mQlNGFE=";
   };
 
   npmDepsHash = "sha256-t+lYPVN/7mQak6A0VJUxnIj34iHB47nbcCV/dsO1/2E=";
