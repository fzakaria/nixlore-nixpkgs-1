From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams-for-linux: 2.0.16 -> 2.0.17
Date: Tue, 17 Jun 2025 10:11:27 +0000
Message-ID: <417493.patch.372d69aa3199@nixpkgs.nixlore.dev>
In-Reply-To: <417493@nixpkgs.nixlore.dev>
References: <417493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417493/commits/372d69aa31995619490a557c5dfa8c67eedddcf3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/IsmaelMartinez/teams-for-linux/compare/v2.0.16...v2.0.17
---
 pkgs/by-name/te/teams-for-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 5d2c282439ce..c5ce92df5645 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -16,16 +16,16 @@
 
 buildNpmPackage rec {
   pname = "teams-for-linux";
-  version = "2.0.16";
+  version = "2.0.17";
 
   src = fetchFromGitHub {
     owner = "IsmaelMartinez";
     repo = "teams-for-linux";
     tag = "v${version}";
-    hash = "sha256-+0sVumtXEJQEP3vFQ7QU4zA4PuqCRDH5+fetD8PqtBg=";
+    hash = "sha256-DKQEWivwJKZ7ZM8z1TNdXN5Fq0W2K3rHBhZ6StdLohY=";
   };
 
-  npmDepsHash = "sha256-I9h/5sIOXJWm/+YJbXQ5QUfoMnTNiOz27LSEiVS4FXA=";
+  npmDepsHash = "sha256-4B6u87gISNVdChviY8NICKr//eHZeo+H1gookekhm50=";
 
   nativeBuildInputs = [
     makeWrapper
