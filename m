From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: 21.0.0 -> 21.0.1
Date: Sun, 06 Apr 2025 21:00:10 +0000
Message-ID: <396647.patch.1f7866f7e4ea@nixpkgs.nixlore.dev>
In-Reply-To: <396647@nixpkgs.nixlore.dev>
References: <396647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396647/commits/1f7866f7e4ea3d5c97851457d197bfa8c4df7c83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dolibarr/dolibarr/compare/refs/tags/21.0.0...refs/tags/21.0.1

Changelog: https://github.com/Dolibarr/dolibarr/releases/tag/21.0.1
(cherry picked from commit bac7f2836320d3b527987382aa99903cc4368f7b)
---
 pkgs/by-name/do/dolibarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index ba87da6065cb..8c0ac47b5ff1 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "21.0.0";
+  version = "21.0.1";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
     tag = finalAttrs.version;
-    hash = "sha256-OTYX9CZ1gQlAOsrWIMJwhH8QPDM2J3MM183/Tj18jHg=";
+    hash = "sha256-aOFqfXsT1kmQwIB8clLMQaMeZtsyIYCxCGqaGCjlBRY=";
   };
 
   dontBuild = true;
