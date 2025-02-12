From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Format: lib/versions.nix
Date: Wed, 12 Feb 2025 07:43:22 +0000
Message-ID: <381381.patch.d89ad6c70e0e@nixpkgs.nixlore.dev>
In-Reply-To: <381381@nixpkgs.nixlore.dev>
References: <381381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381381/commits/d89ad6c70e0e89aaae75e9f886878ea4e103965a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/versions.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/lib/versions.nix b/lib/versions.nix
index cde0acaef0a9..2355655f179a 100644
--- a/lib/versions.nix
+++ b/lib/versions.nix
@@ -6,7 +6,6 @@ rec {
   /**
     Break a version string into its component parts.
 
-
     # Examples
     :::{.example}
     ## `splitVersion` usage example
@@ -23,14 +22,12 @@ rec {
   /**
     Get the major version string from a string.
 
-
     # Inputs
 
     `v`
 
     : 1\. Function argument
 
-
     # Examples
     :::{.example}
     ## `major` usage example
@@ -47,14 +44,12 @@ rec {
   /**
     Get the minor version string from a string.
 
-
     # Inputs
 
     `v`
 
     : 1\. Function argument
 
-
     # Examples
     :::{.example}
     ## `minor` usage example
@@ -71,14 +66,12 @@ rec {
   /**
     Get the patch version string from a string.
 
-
     # Inputs
 
     `v`
 
     : 1\. Function argument
 
-
     # Examples
     :::{.example}
     ## `patch` usage example
@@ -96,14 +89,12 @@ rec {
     Get string of the first two parts (major and minor)
     of a version string.
 
-
     # Inputs
 
     `v`
 
     : 1\. Function argument
 
-
     # Examples
     :::{.example}
     ## `majorMinor` usage example
@@ -120,7 +111,6 @@ rec {
   /**
     Pad a version string with zeros to match the given number of components.
 
-
     # Inputs
 
     `n`
@@ -131,7 +121,6 @@ rec {
 
     : 2\. Function argument
 
-
     # Examples
     :::{.example}
     ## `pad` usage example
