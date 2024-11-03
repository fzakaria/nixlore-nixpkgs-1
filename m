From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: 5.6.1.1 -> 5.7.0.1
Date: Sun, 03 Nov 2024 16:23:38 +0000
Message-ID: <353423.patch.ac94fa1a2d16@nixpkgs.nixlore.dev>
In-Reply-To: <353423@nixpkgs.nixlore.dev>
References: <353423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353423/commits/ac94fa1a2d16eacc214688a6c0e489701dc612f6
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kukuruzka165/materialgram/compare/refs/tags/v5.6.1.1...v5.7.0.1

Changelog: https://github.com/kukuruzka165/materialgram/releases/tag/v5.7.0.1
---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 3ab41652a09c..2ed78e29b516 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -6,14 +6,14 @@
 telegram-desktop.overrideAttrs (
   finalAttrs: previousAttrs: {
     pname = "materialgram";
-    version = "5.6.1.1";
+    version = "5.7.0.1";
 
     src = fetchFromGitHub {
       owner = "kukuruzka165";
       repo = "materialgram";
       rev = "refs/tags/v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-e2ZLUooPMs0qB97BDyCiOUeD7cc+MuF5of65mEeJr04=";
+      hash = "sha256-YdLUwXMATla64KSYnXLXwLl0KktNoB/IuHIIY44R1VY=";
     };
 
     meta = previousAttrs.meta // {
