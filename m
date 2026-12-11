From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: 2026.10.0 -> 2026.10.1
Date: Fri, 11 Dec 2026 15:23:31 +0000
Message-ID: <600852.patch.6b177fcf6322@nixpkgs.nixlore.dev>
In-Reply-To: <600852@nixpkgs.nixlore.dev>
References: <600852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600852/commits/6b177fcf632207917a82d8ed39c7817bf83dd5c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20261210-release-2026-10-1/

Fixes:
CVE-2026-148587, CVE-2026-148588, CVE-2026-148669, CVE-2026-148586,
CVE-2026-131172, CVE-2026-148668, CVE-2026-148589, CVE-2026-148590,
CVE-2026-131165

(cherry picked from commit 6aa9bd6c7b2e0a881bb45c7802b697c428966c55)
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 813fd6d9d275..c0e3db3df63b 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -41,14 +41,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pretix";
-  version = "2026.10.0";
+  version = "2026.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WT/t8J5mGSMlrxkxWnZXbJUApqGqbQyUnt/aPzsHcy4=";
+    hash = "sha256-Uw6ZyFW6gtJbiRD2CMz55ePMnPqyCzIT2CPo7eZFWcs=";
   };
 
   patches = [
