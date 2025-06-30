From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markdown-oxide: 0.25.2 -> 0.25.3
Date: Mon, 30 Jun 2025 10:50:26 +0000
Message-ID: <421211.patch.98105980f1fb@nixpkgs.nixlore.dev>
In-Reply-To: <421211@nixpkgs.nixlore.dev>
References: <421211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421211/commits/98105980f1fb3341d58ceb09421bc1621e3d7266
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Feel-ix-343/markdown-oxide/releases/tag/v0.25.3
Diff:
https://github.com/Feel-ix-343/markdown-oxide/compare/v0.25.2...v0.25.3
---
 pkgs/by-name/ma/markdown-oxide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/markdown-oxide/package.nix b/pkgs/by-name/ma/markdown-oxide/package.nix
index 509ce2b8967b..981d271bf3f7 100644
--- a/pkgs/by-name/ma/markdown-oxide/package.nix
+++ b/pkgs/by-name/ma/markdown-oxide/package.nix
@@ -5,13 +5,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "markdown-oxide";
-  version = "0.25.2";
+  version = "0.25.3";
 
   src = fetchFromGitHub {
     owner = "Feel-ix-343";
     repo = "markdown-oxide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LXFZAMxg2Mlatwx7d4ozofr7H9nrqDxai9U/oB4vkqA=";
+    hash = "sha256-LBY7hLen6jhOBsOIl9f5rFVH66FbLbuYgLl1xtzTRQg=";
   };
 
   useFetchCargoVendor = true;
